# Preparar a turma (professor)

Este documento é do professor. Ele descreve como os estudantes passam a ter um repositório de equipe e acesso de escrita a ele. Os estudantes usam o [guia de entrega](entrega.md) e o [roteiro de git](guia-git.md).

> O **GitHub Classroom foi descontinuado em 28 de agosto de 2026**: site, APIs e serviços relacionados foram decomissionados, e os *rosters* integrados por LTI são apagados conforme a política de retenção do GitHub. Contas, repositórios e organizações criados para uso com o Classroom não foram afetados. O fluxo abaixo não depende dele.

## Modelo

Um repositório por equipe, **dentro da organização** [IFG-RSS](https://github.com/IFG-RSS), criado pelo professor. Os estudantes entram como colaboradores com permissão de escrita.

| | Repositório na organização (adotado) | Fork na conta do estudante |
|---|---|---|
| Dono | o professor | um estudante |
| Se o estudante sair ou apagar | nada se perde | a equipe perde o trabalho e o professor perde o acesso |
| Acesso do professor | garantido, administrativo | nenhum, salvo convite |
| Visibilidade | escolha do professor | pública, como todo fork de repositório público |
| Permissões | por equipe | escrita para todos, sem níveis |

O repositório de cada equipe recebe **o histórico deste repositório**, e não uma cópia sem passado. Isso importa: com o histórico compartilhado, `git merge upstream/main` é avanço rápido na equipe. Repositório gerado a partir de *template* exigiria `--allow-unrelated-histories`, armadilha desnecessária para quem está aprendendo git.

## 1. Coletar os usuários GitHub

Peça a cada estudante o **nome de usuário do GitHub** por um canal da instituição (SIGAA, formulário interno, e-mail acadêmico) — nunca por *issue* ou arquivo neste repositório, que é público.

Quem não tem conta cria uma em [github.com/signup](https://github.com/signup). Oriente a usar o e-mail acadêmico e a **ativar a autenticação em dois fatores**. Quem tem menos de 13 anos não pode ter conta, conforme os termos do GitHub; para menores de idade em geral, confira as regras da instituição sobre uso de serviços externos antes de exigir a conta.

## 2. Manter a correspondência fora do repositório

A nota é lançada por estudante, mas o repositório é indexado por usuário GitHub. A tabela que liga um ao outro contém dado pessoal e **fica fora do git**:

| Matrícula | Nome | Usuário GitHub | Equipe |
|---|---|---|---|

Guarde-a em planilha institucional ou em repositório privado seu. Não a coloque aqui, nem em `EQUIPE.md`, nem no caderno de estudos: os repositórios da equipe podem ser abertos a outras turmas e este é público.

Sem essa tabela, `make estudos` mostra `usuario-github 41/41` e não há como saber de quem é a nota.

## 3. Criar os repositórios e adicionar os estudantes

Monte um arquivo de equipes **fora deste repositório**, uma linha por equipe, com o nome da equipe seguido dos usuários GitHub:

```text
equipe-01 ana-souza bruno-lima carla-dias
equipe-02 diego-rocha elisa-matos
```

Depois:

```bash
ferramentas/criar-repos-equipes.sh ~/turmas/2026-equipes.txt           # simulação
ferramentas/criar-repos-equipes.sh --executar ~/turmas/2026-equipes.txt
```

Sem `--executar` o script apenas mostra o que faria. Com `--executar` ele, para cada equipe: cria `atp-2026-<equipe>` privado na organização, envia o histórico deste repositório e convida cada usuário como colaborador com permissão de escrita. O script exige o [GitHub CLI](https://cli.github.com) autenticado (`gh auth status`) e é ferramenta do professor — os estudantes não precisam dele.

Cada convite precisa ser **aceito** pelo estudante, em `https://github.com/IFG-RSS/atp-2026-<equipe>/invitations` ou pelo e-mail do GitHub. Confira os pendentes:

```bash
gh api repos/IFG-RSS/atp-2026-equipe-01/invitations --jq '.[] | .invitee.login'
```

Pela interface, o mesmo é **Settings → Collaborators and teams → Add people** em cada repositório.

## 4. Informar as equipes

Envie a cada equipe a URL do seu repositório e aponte o [guia de entrega](entrega.md) e o [roteiro de git](guia-git.md). O `upstream` já está documentado lá apontando para este repositório.

## Durante o curso

**Publicar correção de enunciado ou material novo:** commit aqui e `git push`. As equipes recebem com `git fetch upstream && git merge upstream/main`, que avança sem conflito porque as pastas dos projetos e `estudos/` só recebem arquivos novos delas.

**Conferir os cadernos de uma equipe:**

```bash
git clone git@github.com:IFG-RSS/atp-2026-equipe-01.git /tmp/equipe-01
cd /tmp/equipe-01 && make estudos
git log --follow --format='%ad %an %s' --date=short -- estudos/<usuario>.md
```

**Estudante que troca de conta GitHub:** adicione a conta nova como colaboradora, atualize a tabela da seção 2 e renomeie o arquivo do caderno em `estudos/` em um commit que diga o motivo. Os commits antigos continuam com o autor antigo; é a tabela que preserva o vínculo.

**Estudante que entra depois:** basta adicioná-lo ao repositório da equipe e à tabela.

**Ao fim do semestre:** arquive os repositórios (**Settings → Archive this repository**) em vez de apagá-los. Ficam somente para leitura e preservam a evidência de avaliação.
