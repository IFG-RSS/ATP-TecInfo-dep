# Preparar a turma (professor)

Este documento é do professor. Ele descreve como cada estudante passa a ter um repositório próprio e acesso de escrita a ele. Os estudantes usam o [guia de entrega](entrega.md) e o [roteiro de git](guia-git.md).

> O **GitHub Classroom foi descontinuado em 28 de agosto de 2026**: site, APIs e serviços relacionados foram decomissionados, e os *rosters* integrados por LTI são apagados conforme a política de retenção do GitHub. Contas, repositórios e organizações criados para uso com o Classroom não foram afetados. O fluxo abaixo não depende dele.

## Modelo

Um repositório por estudante, **dentro da organização** [IFG-RSS](https://github.com/IFG-RSS), criado pelo professor. O estudante entra como colaborador com permissão de escrita. Para trabalho em equipe, basta pôr vários usuários no mesmo repositório (seção 3).

| | Repositório na organização (adotado) | Fork na conta do estudante |
|---|---|---|
| Dono | o professor | um estudante |
| Se o estudante sair ou apagar | nada se perde | o trabalho se perde e o professor perde o acesso |
| Acesso do professor | garantido, administrativo | nenhum, salvo convite |
| Visibilidade | escolha do professor | pública, como todo fork de repositório público |
| Permissões | por repositório | escrita para todos, sem níveis |

Cada repositório recebe **o histórico deste repositório**, e não uma cópia sem passado. Isso importa: com o histórico compartilhado, `git merge upstream/main` é avanço rápido na máquina do estudante. Repositório gerado a partir de *template* exigiria `--allow-unrelated-histories`, armadilha desnecessária para quem está aprendendo git.

## 1. Coletar os usuários GitHub

Peça a cada estudante o **nome de usuário do GitHub** por um canal da instituição (SIGAA, formulário interno, e-mail acadêmico) — nunca por *issue* ou arquivo neste repositório, que é público.

Quem não tem conta cria uma em [github.com/signup](https://github.com/signup). Oriente a usar o e-mail acadêmico e a **ativar a autenticação em dois fatores**. Quem tem menos de 13 anos não pode ter conta, conforme os termos do GitHub; para menores de idade em geral, confira as regras da instituição sobre uso de serviços externos antes de exigir a conta.

## 2. Manter a correspondência fora do repositório

A nota é lançada por estudante, mas o repositório é indexado por usuário GitHub. A tabela que liga um ao outro contém dado pessoal e **fica fora do git**:

| Matrícula | Nome | Usuário GitHub | Repositório |
|---|---|---|---|

Guarde-a em planilha institucional ou em repositório privado seu. Não a coloque aqui nem no caderno de estudos: o histórico do git é permanente e os repositórios podem ser abertos ou arquivados depois.

Sem essa tabela, `make estudos` mostra `usuario-github 41/41` e não há como saber de quem é a nota.

## 3. Criar os repositórios e adicionar os estudantes

Monte um arquivo **fora deste repositório**, uma linha por repositório: um rótulo, que vira o sufixo do nome, seguido dos usuários GitHub que terão escrita nele. Um usuário por linha dá um repositório individual:

```text
ana-clara  usuario-exemplo-1
fernanda   usuario-exemplo-2
```

Vários usuários na mesma linha dão um repositório compartilhado:

```text
equipe-01  ana-souza bruno-lima carla-dias
```

Depois:

```bash
ferramentas/criar-repos-equipes.sh ~/turmas/2026-estudantes.txt           # simulação
ferramentas/criar-repos-equipes.sh --executar ~/turmas/2026-estudantes.txt
```

Sem `--executar` o script apenas mostra o que faria, e falha se o arquivo tiver rótulo inválido ou linha sem usuário. Com `--executar` ele, para cada linha: cria `atp-2026-<rótulo>` privado na organização, envia o histórico deste repositório e convida cada usuário como colaborador com permissão de escrita. O script exige o [GitHub CLI](https://cli.github.com) autenticado (`gh auth status`) e é ferramenta do professor — os estudantes não precisam dele.

Antes de executar, confirme que cada usuário existe: um nome digitado errado convida um desconhecido, com permissão de escrita.

```bash
gh api users/<usuario> --jq '.login + " | " + (.name // "sem nome")'
```

Cada convite precisa ser **aceito** pelo estudante, em `https://github.com/IFG-RSS/atp-2026-<rótulo>/invitations` ou pelo e-mail do GitHub. Confira os pendentes:

```bash
gh api repos/IFG-RSS/atp-2026-ana-clara/invitations --jq '.[] | .invitee.login'
```

Pela interface, o mesmo é **Settings → Collaborators and teams → Add people** em cada repositório.

## 4. Informar os estudantes

Envie a cada um a URL do seu repositório e aponte o [guia de entrega](entrega.md) e o [roteiro de git](guia-git.md). O `upstream` já está documentado lá apontando para este repositório.

## Durante o curso

A rotina de correção de cada projeto — passagem mecânica, leitura do diário, arguição e a issue de feedback — está em [corrigir as entregas](correcao.md).

**Publicar correção de enunciado ou material novo:** commit aqui e `git push`. Os estudantes recebem com `git fetch upstream && git merge upstream/main`, que avança sem conflito porque as pastas dos projetos e `estudos/` só recebem arquivos novos deles.

**Conferir o caderno de um estudante:**

```bash
git clone git@github.com:IFG-RSS/atp-2026-ana-clara.git /tmp/ana-clara
cd /tmp/ana-clara && make estudos
git log --follow --format='%ad %an %s' --date=short -- estudos/<usuario>.md
```

**Estudante que troca de conta GitHub:** adicione a conta nova como colaboradora, atualize a tabela da seção 2 e renomeie o arquivo do caderno em `estudos/` em um commit que diga o motivo. Os commits antigos continuam com o autor antigo; é a tabela que preserva o vínculo.

**Estudante que entra depois:** acrescente uma linha ao arquivo da seção 3 e rode o script de novo; repositórios que já existem não são recriados.

**Ao fim do ano letivo:** arquive os repositórios (**Settings → Archive this repository**) em vez de apagá-los. Ficam somente para leitura e preservam a evidência de avaliação.
