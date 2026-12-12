#!/bin/sh
# Confere o estado das entregas de um projeto nos repositórios dos estudantes.
# Ferramenta do professor; os estudantes não precisam dela. Veja docs/correcao.md.
#
# O script faz a passagem mecânica da correção: clona ou atualiza cada
# repositório, compila as fontes do projeto com as opções do curso e procura
# indícios de que o diário foi preenchido. Ele NÃO executa nenhum programa do
# estudante e NÃO roda make nos repositórios clonados.
#
# Uso:
#   ferramentas/conferir-entregas.sh --projeto 1 <arquivo-de-estudantes>
#   ferramentas/conferir-entregas.sh --projeto 1 --atualizar <arquivo>
#   ferramentas/conferir-entregas.sh --projeto 1 --data 2026-05-15 <arquivo>
#
# --atualizar  busca commits novos nos clones que já existem
# --data       confere o estado do repositório até aquela data (o prazo) e
#              conta os commits que chegaram depois
#
# Com --data, vale a hora em que o commit CHEGOU ao GitHub, e não a data
# gravada no commit, que o estudante controla. Para isso o script consulta o
# registro de envios do repositório com o GitHub CLI (gh). Sem o gh, ou se a
# consulta falhar, ele usa a data do commit e marca a linha com "*": trate
# essa linha como indício e confira a aba Activity do repositório.
#
# O arquivo de estudantes é o mesmo usado por criar-repos-equipes.sh: uma linha
# por repositório, com o rótulo seguido dos usuários GitHub. Ele contém dado
# pessoal e fica FORA deste repositório.
#
# Colunas da tabela:
#   Diário   indícios de preenchimento: C contrato, P Portugol, T testes,
#            R retrospectiva; ponto no lugar da letra quer dizer "não achei"
#   Testes   linhas da tabela de testes com a coluna "Saída obtida" preenchida
#   IA       declaração de ferramentas e IA preenchida no diário
#   Fontes   arquivos .c na pasta do projeto, incluídas as subpastas
#   Avisos   fontes que não compilam ou que compilam com avisos
#   Caderno  itens do Autoteste marcados no material do projeto
#   Commits  commits do estudante que tocaram a pasta do projeto
#   Último   data do último commit do estudante na pasta do projeto
#   Depois   commits do estudante na pasta do projeto que chegaram após o
#            prazo (só com --data)
#
# Commits, Último e Depois não contam os commits do repositório da disciplina
# (os que criaram e corrigiram os enunciados): projeto que o estudante não
# tocou aparece com 0 commits.
#
# As colunas Diário e Testes são indício, não prova: elas dizem onde olhar, e a
# leitura do diário continua sendo sua. Entrega incompleta não é erro do script;
# erro é repositório que não pode ser lido.
#
# Variáveis de ambiente: ORG (padrão IFG-RSS), PREFIXO (padrão atp-2026),
# DIR (padrão ~/turmas/<PREFIXO>), BASE (clone do repositório da disciplina;
# padrão: o repositório em que este script está), FUSO (horas em relação a
# UTC para o fim do dia do prazo; padrão -3), CC, CFLAGS.

set -u

ORG=${ORG:-IFG-RSS}
PREFIXO=${PREFIXO:-atp-2026}
DIR=${DIR:-$HOME/turmas/$PREFIXO}
CC=${CC:-cc}
CFLAGS=${CFLAGS:--std=c17 -Wall -Wextra -Wpedantic -Wconversion}
ESPERADOS='5 5 5 5 5 6 5 5'
BASE=${BASE:-$(cd "$(dirname "$0")/.." && pwd)}
FUSO=${FUSO:--3}

PROJETO=
DATA=
ATUALIZAR=nao

while [ "$#" -gt 0 ]; do
    case "$1" in
        --projeto) PROJETO=${2:-}; shift 2 ;;
        --data) DATA=${2:-}; shift 2 ;;
        --atualizar) ATUALIZAR=sim; shift ;;
        -h|--help) sed -n '2,53p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        -*) echo "Opção desconhecida: $1" >&2; exit 2 ;;
        *) break ;;
    esac
done

if [ "$#" -ne 1 ] || [ -z "$PROJETO" ]; then
    echo "Uso: $0 --projeto <0-7> [--atualizar] [--data AAAA-MM-DD] <arquivo-de-estudantes>" >&2
    exit 2
fi

case "$PROJETO" in
    [0-7]) ;;
    *) echo "ERRO: --projeto aceita de 0 a 7." >&2; exit 2 ;;
esac

if [ -n "$DATA" ]; then
    case "$DATA" in
        [0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9]) ;;
        *) echo "ERRO: --data usa o formato AAAA-MM-DD." >&2; exit 2 ;;
    esac
fi

case "$FUSO" in
    [0-9]|[0-9][0-9]|-[0-9]|-[0-9][0-9]) ;;
    *) echo "ERRO: FUSO é um número inteiro de horas, como -3." >&2; exit 2 ;;
esac

arquivo=$1
[ -f "$arquivo" ] || { echo "ERRO: $arquivo não existe." >&2; exit 1; }
command -v git >/dev/null 2>&1 || { echo "ERRO: git não encontrado." >&2; exit 1; }

esperado_caderno=$(echo "$ESPERADOS" | cut -d' ' -f$((PROJETO + 1)))

case "${ORIGEM_SSH:-auto}" in
    sim) protocolo=ssh ;;
    nao) protocolo=https ;;
    *)
        case "$(git remote get-url origin 2>/dev/null || echo https)" in
            git@*) protocolo=ssh ;;
            *) protocolo=https ;;
        esac
        ;;
esac

if ! git -C "$BASE" rev-parse --git-dir >/dev/null 2>&1; then
    echo "ERRO: $BASE não é um clone do repositório da disciplina (variável BASE)." >&2
    exit 1
fi

usar_gh=nao
if [ -n "$DATA" ]; then
    if command -v gh >/dev/null 2>&1; then
        usar_gh=sim
    else
        echo "AVISO: gh não encontrado; o prazo será conferido pela data do commit." >&2
    fi
fi

mkdir -p "$DIR"
trabalho=$(mktemp -d "${TMPDIR:-/tmp}/conferir-entregas.XXXXXX")
trap 'rm -rf "$trabalho"' EXIT INT TERM

# Diz se uma seção do diário tem conteúdo além do título.
secao_preenchida() {
    awk -v titulo="$2" '
        index($0, "## ") == 1 { ativa = ($0 == "## " titulo); next }
        ativa && $0 ~ /[^[:space:]]/ { encontrou = 1 }
        END { exit (encontrou ? 0 : 1) }
    ' "$1"
}

# O contrato está preenchido quando algum dos quatro campos tem valor.
contrato_preenchido() {
    awk '
        index($0, "## ") == 1 { ativa = ($0 == "## Contrato"); next }
        ativa && /^- [^:]+:[[:space:]]*[^[:space:]]/ { encontrou = 1 }
        END { exit (encontrou ? 0 : 1) }
    ' "$1"
}

# A retrospectiva está preenchida quando há linha que não é uma das perguntas
# do modelo (as perguntas terminam em "?").
retrospectiva_preenchida() {
    awk '
        index($0, "## ") == 1 { ativa = ($0 == "## Retrospectiva"); next }
        ativa && $0 ~ /[^[:space:]]/ && $0 !~ /\?[[:space:]]*$/ { encontrou = 1 }
        END { exit (encontrou ? 0 : 1) }
    ' "$1"
}

# Linhas da tabela de testes com a quarta coluna preenchida.
testes_com_evidencia() {
    awk -F'|' '
        index($0, "## ") == 1 { ativa = ($0 == "## Casos de teste"); next }
        !ativa { next }
        $0 !~ /^\|/ { next }
        NF < 6 { next }
        {
            obtida = $5
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", obtida)
            caso = $2
            gsub(/^[[:space:]]+|[[:space:]]+$/, "", caso)
            if (caso == "Caso" || caso ~ /^[-:]+$/) { next }
            if (obtida != "" && obtida !~ /^[-:]+$/) { n++ }
        }
        END { print n + 0 }
    ' "$1"
}

# Itens de Autoteste marcados no material indicado.
itens_marcados() {
    awk -v material="$2" '
        index($0, "## ") == 1 {
            ativa = ($2 == "Material" && $3 == material)
            next
        }
        ativa && /^- \[[xX]\]/ { n++ }
        END { print n + 0 }
    ' "$1"
}

# Imprime o commit em que o ramo padrão estava no GitHub ao fim do dia do
# prazo, pelo registro de envios do repositório. Falha se não houver consulta.
estado_no_prazo() {
    ramo=$(git -C "$2" symbolic-ref --short refs/remotes/origin/HEAD 2>/dev/null) || return 1
    ramo=${ramo#origin/}
    gh api --paginate "repos/$1/activity?ref=$ramo&per_page=100" --jq "
        ((\"${DATA}T23:59:59Z\" | fromdateiso8601) - ($FUSO * 3600)) as \$limite
        | [.[] | select((.timestamp | sub(\"\\\\.[0-9]+\"; \"\") | fromdateiso8601) <= \$limite)]
        | first | .after // empty" </dev/null 2>/dev/null > "$trabalho/envios.txt" || return 1
    echo "ok"
    head -1 "$trabalho/envios.txt"
}

cabecalho() {
    if [ -n "$DATA" ]; then
        printf '%-18s %-6s %6s %4s %6s %6s %8s %7s %10s %6s\n' \
            Estudante Diário Testes IA Fontes Avisos Caderno Commits Último Depois
    else
        printf '%-18s %-6s %6s %4s %6s %6s %8s %7s %10s\n' \
            Estudante Diário Testes IA Fontes Avisos Caderno Commits Último
    fi
    printf '%s\n' '----------------------------------------------------------------------------------------'
}

echo "Projeto $PROJETO   organização: $ORG   clones em: $DIR"
if [ -n "$DATA" ]; then
    echo "Prazo: $DATA (o estado conferido é o que estava no GitHub ao fim desse dia)"
fi
echo
cabecalho

falhas=0
avisos_totais=0
sem_registro=0

while IFS= read -r linha || [ -n "$linha" ]; do
    case "$linha" in ''|\#*) continue ;; esac

    # shellcheck disable=SC2086
    set -- $linha
    rotulo=$1
    shift
    usuarios=$*

    case "$rotulo" in
        *[!A-Za-z0-9._-]*)
            echo "ERRO: rótulo inválido: $rotulo" >&2
            falhas=$((falhas + 1))
            continue
            ;;
    esac

    repo="$PREFIXO-$rotulo"
    destino="$DIR/$rotulo"
    if [ "$protocolo" = ssh ]; then
        url="git@github.com:$ORG/$repo.git"
    else
        url="https://github.com/$ORG/$repo.git"
    fi

    if [ ! -d "$destino/.git" ]; then
        if ! git clone --quiet "$url" "$destino" 2>"$trabalho/git.txt"; then
            echo "ERRO: não foi possível clonar $ORG/$repo:" >&2
            sed 's/^/  /' "$trabalho/git.txt" >&2
            falhas=$((falhas + 1))
            continue
        fi
    elif [ "$ATUALIZAR" = sim ]; then
        if ! git -C "$destino" fetch --quiet origin 2>"$trabalho/git.txt"; then
            echo "ERRO: não foi possível atualizar $ORG/$repo:" >&2
            sed 's/^/  /' "$trabalho/git.txt" >&2
            falhas=$((falhas + 1))
            continue
        fi
    fi

    # Os commits do repositório da disciplina entram como referência, para
    # não serem contados como trabalho do estudante.
    if ! git -C "$destino" fetch --quiet "$BASE" \
            '+refs/heads/*:refs/remotes/base/local/*' \
            '+refs/remotes/*:refs/remotes/base/remoto/*' 2>"$trabalho/git.txt"; then
        echo "ERRO: não foi possível ler os commits da disciplina em $BASE:" >&2
        sed 's/^/  /' "$trabalho/git.txt" >&2
        falhas=$((falhas + 1))
        continue
    fi

    marca=
    if [ -n "$DATA" ]; then
        ref=
        consultado=nao
        if [ "$usar_gh" = sim ] && estado_no_prazo "$ORG/$repo" "$destino" > "$trabalho/estado.txt"; then
            consultado=sim
            ref=$(sed -n '2p' "$trabalho/estado.txt")
            if [ -n "$ref" ] && ! git -C "$destino" cat-file -e "$ref^{commit}" 2>/dev/null; then
                git -C "$destino" fetch --quiet origin "$ref" 2>/dev/null || true
            fi
        fi
        if [ "$consultado" = nao ]; then
            marca='*'
            sem_registro=$((sem_registro + 1))
            ref=$(git -C "$destino" rev-list -1 --before="$DATA 23:59:59" origin/HEAD 2>/dev/null || true)
        fi
        if [ -z "$ref" ]; then
            printf '%-18s %s\n' "$rotulo$marca" "sem nenhum envio até $DATA"
            continue
        fi
    else
        ref=$(git -C "$destino" rev-parse origin/HEAD 2>/dev/null || true)
        if [ -z "$ref" ]; then
            echo "ERRO: $ORG/$repo não tem o ramo padrão publicado." >&2
            falhas=$((falhas + 1))
            continue
        fi
    fi

    if ! git -C "$destino" checkout --quiet --detach "$ref" 2>"$trabalho/git.txt"; then
        echo "ERRO: não foi possível conferir $ORG/$repo em $ref:" >&2
        sed 's/^/  /' "$trabalho/git.txt" >&2
        falhas=$((falhas + 1))
        continue
    fi

    pasta=$(ls -d "$destino"/projetos/0"$PROJETO"-* 2>/dev/null | head -1 || true)
    if [ -z "$pasta" ]; then
        echo "ERRO: $rotulo não tem a pasta do projeto $PROJETO." >&2
        falhas=$((falhas + 1))
        continue
    fi
    relativa="projetos/$(basename "$pasta")"

    diario="$pasta/diario.md"
    flags=
    testes=0
    ia='--'
    if [ -f "$diario" ]; then
        if contrato_preenchido "$diario"; then flags="${flags}C"; else flags="${flags}."; fi
        if secao_preenchida "$diario" Portugol; then flags="${flags}P"; else flags="${flags}."; fi
        testes=$(testes_com_evidencia "$diario")
        if [ "$testes" -gt 0 ]; then flags="${flags}T"; else flags="${flags}."; fi
        if retrospectiva_preenchida "$diario"; then flags="${flags}R"; else flags="${flags}."; fi
        if secao_preenchida "$diario" 'Ferramentas e IA'; then ia=ok; else ia='--'; fi
    else
        flags='falta'
    fi

    fontes=0
    avisos=0
    log_erros="$DIR/erros-$rotulo-p$PROJETO.txt"
    rm -f "$log_erros"
    find "$pasta" -type f -name '*.c' | sort > "$trabalho/fontes.txt"
    while IFS= read -r fonte; do
        fontes=$((fontes + 1))
        if ! $CC $CFLAGS -I"$pasta" -I"$(dirname "$fonte")" -c "$fonte" -o "$trabalho/objeto.o" 2>"$trabalho/cc.txt" ||
                [ -s "$trabalho/cc.txt" ]; then
            avisos=$((avisos + 1))
            {
                echo "== ${fonte#"$pasta"/}"
                cat "$trabalho/cc.txt"
                echo
            } >> "$log_erros"
        fi
    done < "$trabalho/fontes.txt"
    [ "$avisos" -eq 0 ] || avisos_totais=$((avisos_totais + 1))

    marcados=0
    cadernos=0
    for usuario in $usuarios; do
        caderno="$destino/estudos/$usuario.md"
        if [ -f "$caderno" ]; then
            cadernos=$((cadernos + 1))
            marcados=$((marcados + $(itens_marcados "$caderno" "$PROJETO")))
        fi
    done
    if [ "$cadernos" -eq 0 ]; then
        caderno_col='sem'
    else
        caderno_col="$marcados/$esperado_caderno"
    fi

    commits=$(git -C "$destino" rev-list --count "$ref" --not --remotes=base \
        -- "$relativa" 2>/dev/null || echo 0)
    ultimo=$(git -C "$destino" log -1 --format=%ad --date=short "$ref" --not --remotes=base \
        -- "$relativa" 2>/dev/null || true)
    [ -n "$ultimo" ] || ultimo='--'

    if [ -n "$DATA" ]; then
        depois=$(git -C "$destino" rev-list --count origin/HEAD --not "$ref" --remotes=base \
            -- "$relativa" 2>/dev/null || echo 0)
        printf '%-18s %-6s %6s %4s %6s %6s %8s %7s %10s %6s\n' \
            "$rotulo$marca" "$flags" "$testes" "$ia" "$fontes" "$avisos" \
            "$caderno_col" "$commits" "$ultimo" "$depois"
    else
        printf '%-18s %-6s %6s %4s %6s %6s %8s %7s %10s\n' \
            "$rotulo" "$flags" "$testes" "$ia" "$fontes" "$avisos" \
            "$caderno_col" "$commits" "$ultimo"
    fi
done < "$arquivo"

echo
if [ "$avisos_totais" -gt 0 ]; then
    echo "Erros e avisos de compilação em $DIR/erros-<estudante>-p$PROJETO.txt"
fi
if [ "$sem_registro" -gt 0 ]; then
    echo "* prazo conferido pela data do commit, que o estudante controla: confira a aba Activity."
fi
if [ "$falhas" -gt 0 ]; then
    echo "$falhas repositório(s) não pôde(puderam) ser conferido(s)."
    exit 1
fi
echo "Todos os repositórios foram lidos. A leitura do diário e a arguição são a próxima etapa."
