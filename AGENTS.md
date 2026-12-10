# AGENTS.md

## Visão geral

Este repositório pertence à disciplina de dependência em ATP do curso Técnico Integrado em Informática para a Internet do IFG – Câmpus Inhumas.

O projeto contém material PBL em Markdown, modelos em C17, oito projetos progressivos e um material de estudo por projeto em `materiais/`. Preserve a coerência entre `README.md`, `docs/plano-do-curso.md`, `docs/guia-de-avanco.md` (intervalos de aulas por projeto) e as cargas horárias declaradas nos projetos.

## Diretrizes de trabalho

- Preserve o português do Brasil na documentação e nos textos voltados aos estudantes.
- Faça mudanças pequenas e diretamente relacionadas à tarefa solicitada.
- Não presuma linguagem, framework, gerenciador de pacotes ou ferramenta de build enquanto eles não estiverem definidos no repositório.
- Não adicione dependências, arquivos gerados ou configurações de ferramentas sem necessidade demonstrável.
- Nunca inclua credenciais, tokens, segredos ou dados pessoais no repositório.
- Enunciados inspirados em obras bibliográficas devem ser adaptações autorais com rastreabilidade; não copie longos trechos protegidos.
- Textos em Markdown ficam sob CC BY-NC-SA 4.0 e código (`.c`, `.h`, `.sh`, `Makefile`) sob MIT; novos arquivos seguem essa divisão e não incorporam material com licença incompatível.
- Cada estudante trabalha em um repositório próprio na organização IFG-RSS, criado pelo professor, e não em fork; `docs/turmas.md` descreve a criação e `docs/entrega.md` e `docs/guia-git.md` o uso pelos estudantes. Mantenha os três coerentes. `docs/roteiro-de-retomada.md` é um passo a passo que resume essas regras para quem faz ou refaz entregas; ao mudar uma regra, atualize-o também.
- O prazo de um projeto é a última aula do seu intervalo no `docs/guia-de-avanco.md`; o feedback vai em uma issue por projeto no repositório do estudante; a rotina de correção está em `docs/correcao.md`. Preserve a coerência entre esses três e `docs/avaliacao.md`, que fixa os pesos, a lista dos desafios individuais e a conversão da rubrica em nota.
- As URLs de clone documentadas usam HTTPS, com SSH como alternativa.
- O GitHub Classroom foi descontinuado em 28/08/2026; não reintroduza instruções baseadas nele.
- Exemplos em C devem ser compatíveis com C17 e acessíveis a estudantes iniciantes.
- Os exemplos dos materiais usam contextos diferentes dos enunciados dos projetos, para ensinar a técnica sem entregar a solução; blocos de código completos devem compilar sem avisos com as opções do curso.

## Validação

Execute a validação básica com:

```bash
make check
```

Para conferir os cadernos de estudo individuais (contagem de itens de Autoteste por material e compilação dos programas citados):

```bash
make estudos
```

As ferramentas do professor não entram em `make check`, porque dependem de rede e de um arquivo de estudantes fora do repositório. Confira a sintaxe delas com:

```bash
sh -n ferramentas/criar-repos-equipes.sh && sh -n ferramentas/conferir-entregas.sh
```

`ferramentas/criar-repos-equipes.sh` exige o GitHub CLI (`gh`) autenticado. `ferramentas/conferir-entregas.sh` usa o `gh` apenas com `--data`, para conferir o prazo pela hora do envio ao GitHub; sem ele, recorre à data do commit e marca a linha com `*`. Preserve esse comportamento opcional e mantenha-o coerente com `docs/correcao.md`.

Ao adicionar programas aos projetos, compile-os com `-std=c17 -Wall -Wextra -Wpedantic -Wconversion`. Além disso:

1. documente aqui os comandos exatos;
2. execute as verificações relevantes antes de concluir uma alteração;
3. informe claramente qualquer verificação que não tenha sido possível executar.

## Commits e revisão

- Use mensagens de commit curtas e descritivas.
- Antes de finalizar, revise `git diff` e confirme que não há alterações alheias à tarefa.
- Atualize o `README.md` quando uma mudança alterar a forma de instalar, executar ou utilizar o projeto.
