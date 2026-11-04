#!/bin/sh
# Cria um repositório por equipe na organização e convida os estudantes como
# colaboradores com permissão de escrita. Ferramenta do professor; os
# estudantes não precisam dela. Veja docs/turmas.md.
#
# Cada repositório recebe o histórico deste repositório, e não uma cópia sem
# passado: assim "git merge upstream/main" avança rápido na equipe.
#
# Uso:
#   ferramentas/criar-repos-equipes.sh <arquivo>             simula e não altera nada
#   ferramentas/criar-repos-equipes.sh --executar <arquivo>  cria e convida
#
# O arquivo tem uma linha por equipe, com o nome da equipe seguido dos
# usuários GitHub, e deve ficar FORA deste repositório:
#
#   equipe-01 ana-souza bruno-lima carla-dias
#   equipe-02 diego-rocha elisa-matos
#
# Linhas vazias e começadas por # são ignoradas.
#
# Variáveis de ambiente: ORG (padrão IFG-RSS), PREFIXO (padrão atp-2026),
# VISIBILIDADE (private ou public, padrão private), RAMO (padrão main).

set -u

ORG=${ORG:-IFG-RSS}
PREFIXO=${PREFIXO:-atp-2026}
VISIBILIDADE=${VISIBILIDADE:-private}
RAMO=${RAMO:-main}
EXECUTAR=nao

while [ "$#" -gt 0 ]; do
    case "$1" in
        --executar) EXECUTAR=sim; shift ;;
        -h|--help) sed -n '2,27p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
        -*) echo "Opção desconhecida: $1" >&2; exit 2 ;;
        *) break ;;
    esac
done

if [ "$#" -ne 1 ]; then
    echo "Uso: $0 [--executar] <arquivo-de-equipes>" >&2
    exit 2
fi

arquivo=$1

[ -f "$arquivo" ] || { echo "ERRO: $arquivo não existe." >&2; exit 1; }
command -v gh >/dev/null 2>&1 || { echo "ERRO: GitHub CLI (gh) não encontrado." >&2; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "ERRO: gh não autenticado. Rode: gh auth login" >&2; exit 1; }
git rev-parse --verify "$RAMO" >/dev/null 2>&1 || { echo "ERRO: ramo $RAMO não existe aqui." >&2; exit 1; }

case "$VISIBILIDADE" in
    private|public) ;;
    *) echo "ERRO: VISIBILIDADE deve ser private ou public." >&2; exit 1 ;;
esac

case "$(git remote get-url origin 2>/dev/null || echo https)" in
    git@*) protocolo=ssh ;;
    *) protocolo=https ;;
esac

if [ "$EXECUTAR" = nao ]; then
    echo "SIMULAÇÃO: nada será criado nem convidado. Use --executar para valer."
fi
echo "Organização: $ORG   prefixo: $PREFIXO   visibilidade: $VISIBILIDADE   ramo: $RAMO"
echo

falhas=0

while IFS= read -r linha || [ -n "$linha" ]; do
    case "$linha" in ''|\#*) continue ;; esac

    # shellcheck disable=SC2086
    set -- $linha
    equipe=$1
    shift

    case "$equipe" in
        *[!A-Za-z0-9._-]*) echo "ERRO: nome de equipe inválido: $equipe" >&2; falhas=$((falhas + 1)); continue ;;
    esac
    if [ "$#" -eq 0 ]; then
        echo "ERRO: equipe $equipe sem nenhum usuário." >&2
        falhas=$((falhas + 1))
        continue
    fi

    repo="$PREFIXO-$equipe"
    if [ "$protocolo" = ssh ]; then
        url="git@github.com:$ORG/$repo.git"
    else
        url="https://github.com/$ORG/$repo.git"
    fi

    echo "== $ORG/$repo  ($# integrante(s))"

    if [ "$EXECUTAR" = nao ]; then
        echo "   gh repo create $ORG/$repo --$VISIBILIDADE"
        echo "   git push $url $RAMO:refs/heads/$RAMO"
        for usuario in "$@"; do
            echo "   convidar $usuario com permissão de escrita"
        done
        echo
        continue
    fi

    if gh repo view "$ORG/$repo" >/dev/null 2>&1; then
        echo "   repositório já existe, não recriado"
    elif gh repo create "$ORG/$repo" "--$VISIBILIDADE" \
            --description "Algoritmos e Técnicas de Programação — $equipe" >/dev/null; then
        echo "   repositório criado"
    else
        echo "   ERRO: não foi possível criar $ORG/$repo" >&2
        falhas=$((falhas + 1))
        continue
    fi

    if git push --quiet "$url" "$RAMO:refs/heads/$RAMO" 2>/dev/null; then
        echo "   histórico enviado"
    else
        echo "   AVISO: histórico não enviado (o ramo já existe lá ou divergiu)"
    fi

    for usuario in "$@"; do
        case "$usuario" in
            *[!A-Za-z0-9-]*) echo "   ERRO: usuário inválido: $usuario" >&2; falhas=$((falhas + 1)); continue ;;
        esac
        if gh api -X PUT "repos/$ORG/$repo/collaborators/$usuario" \
                -f permission=push >/dev/null 2>&1; then
            echo "   convidado: $usuario"
        else
            echo "   ERRO: não foi possível convidar $usuario" >&2
            falhas=$((falhas + 1))
        fi
    done
    echo
done < "$arquivo"

if [ "$EXECUTAR" = nao ]; then
    if [ "$falhas" -gt 0 ]; then
        echo "$falhas problema(s) no arquivo de equipes. Corrija antes de usar --executar."
        exit 1
    fi
    echo "Fim da simulação, sem problemas no arquivo."
    exit 0
fi

if [ "$falhas" -gt 0 ]; then
    echo "$falhas problema(s). Convites pendentes precisam ser aceitos pelos estudantes."
    exit 1
fi
echo "Pronto. Os convites precisam ser aceitos pelos estudantes."
