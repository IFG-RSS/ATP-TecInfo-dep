#!/bin/sh
# Confere os cadernos de estudo individuais.
#
# Para cada caderno, conta os itens de Autoteste marcados em cada material e
# compila os programas citados no campo "Arquivo:". A compilação usa -c, para
# que trechos sem main() também possam ser conferidos.
#
# Uso:
#   ferramentas/conferir-estudos.sh              confere estudos/*.md
#   ferramentas/conferir-estudos.sh arquivo...   confere os cadernos indicados
#
# Sai com 1 se algum programa citado faltar, não compilar ou compilar com
# avisos, ou se um material tiver mais itens marcados do que existem. Caderno
# incompleto não é erro: o progresso aparece na tabela.

set -u

CC=${CC:-cc}
CFLAGS=${CFLAGS:--std=c17 -Wall -Wextra -Wpedantic -Wconversion}
BUILD_DIR=build/estudos
ESPERADOS='5 5 5 5 5 6 5 5'

if [ "$#" -gt 0 ]; then
    cadernos=$*
else
    cadernos=$(ls estudos/*.md 2>/dev/null || true)
fi

if [ -z "$cadernos" ]; then
    echo "Nenhum caderno encontrado em estudos/."
    echo "Copie modelos/caderno.md para estudos/<seu-usuario-github>.md."
    exit 0
fi

mkdir -p "$BUILD_DIR"
falhas=0

printf '%-22s %5s %5s %5s %5s %5s %5s %5s %5s %8s\n' \
    Caderno M0 M1 M2 M3 M4 M5 M6 M7 Total
printf '%s\n' '--------------------------------------------------------------------------'

for arq in $cadernos; do
    if [ ! -f "$arq" ]; then
        echo "ERRO: $arq não existe." >&2
        falhas=$((falhas + 1))
        continue
    fi

    if ! awk -v nome="$(basename "$arq" .md)" -v esperados="$ESPERADOS" '
        BEGIN { n = split(esperados, e, " "); m = -1; excesso = 0 }
        /^## / {
            if ($2 == "Material" && $3 ~ /^[0-7]$/) { m = $3 + 0 } else { m = -1 }
            next
        }
        /^- \[[xX]\]/ { if (m >= 0) f[m]++ }
        END {
            printf "%-22s", nome
            feitos = 0
            total = 0
            for (i = 1; i <= n; i++) {
                c = f[i - 1] + 0
                if (c > e[i]) { excesso = 1 }
                printf " %5s", c "/" e[i]
                feitos += c
                total += e[i]
            }
            printf " %8s\n", feitos "/" total
            if (excesso) {
                fflush()
                print "  ERRO: " nome " marca mais itens do que o material tem." > "/dev/stderr"
                exit 1
            }
        }
    ' "$arq"; then
        falhas=$((falhas + 1))
    fi

    programas=$(grep -E '^- \*\*Arquivo:\*\*' "$arq" |
        grep -oE '`[^`]+\.c`' | tr -d '`' | sort -u || true)

    for prog in $programas; do
        if [ ! -f "$prog" ]; then
            echo "  ERRO: $arq cita $prog, que não existe." >&2
            falhas=$((falhas + 1))
            continue
        fi
        objeto="$BUILD_DIR/$(echo "$prog" | tr '/' '_').o"
        if ! $CC $CFLAGS -c "$prog" -o "$objeto" 2> "$BUILD_DIR/erro.txt"; then
            echo "  ERRO: $prog não compila:" >&2
            sed 's/^/    /' "$BUILD_DIR/erro.txt" >&2
            falhas=$((falhas + 1))
        elif [ -s "$BUILD_DIR/erro.txt" ]; then
            echo "  ERRO: $prog compila com avisos:" >&2
            sed 's/^/    /' "$BUILD_DIR/erro.txt" >&2
            falhas=$((falhas + 1))
        fi
    done
done

rm -f "$BUILD_DIR/erro.txt"

echo
if [ "$falhas" -gt 0 ]; then
    echo "$falhas problema(s) encontrado(s)."
    exit 1
fi
echo "Nenhum problema encontrado."
