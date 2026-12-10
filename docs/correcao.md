# Corrigir as entregas (professor)

Este documento é do professor. Ele descreve a rotina de correção de um projeto: o que conferir por máquina, o que ler, o que perguntar e onde registrar o feedback. Os estudantes usam o [guia de entrega](entrega.md); a composição da nota e a rubrica estão na [avaliação](avaliacao.md); a criação dos repositórios está em [preparar a turma](turmas.md).

A entrega é o **estado do repositório do estudante no GitHub no prazo** — não há arquivo recebido, nem formulário. Corrigir, aqui, é ler um repositório em três passagens.

## Por que três passagens

As respostas dos Autotestes estão publicadas nos materiais e qualquer programa pode ter sido gerado por uma ferramenta. Nenhuma evidência sozinha sustenta uma nota:

| Passagem | O que decide | Custo por estudante |
|---|---|---|
| 1. mecânica | compila sem avisos; artefatos presentes; ritmo dos commits | segundos, em lote |
| 2. leitura | compreensão, algoritmo e qualidade dos testes | 10 a 15 minutos |
| 3. arguição | se o estudante sustenta o que entregou | 5 minutos, presencial |

A passagem 1 não dá nota: ela diz onde olhar e evita que você gaste leitura num repositório que não compila. A passagem 3 é a que decide em caso de dúvida, e é a única que distingue trabalho próprio de trabalho apresentado como próprio.

## 1. Passagem mecânica

Prepare uma pasta de trabalho **fora deste repositório** — ela guarda clones dos repositórios dos estudantes, que são dado pessoal:

```bash
mkdir -p ~/turmas/atp-2026
```

Com o arquivo de estudantes da [seção 3 de preparar a turma](turmas.md#3-criar-os-repositórios-e-adicionar-os-estudantes), confira um projeto em todos os repositórios de uma vez:

```bash
ferramentas/conferir-entregas.sh --projeto 1 --atualizar ~/turmas/2026-estudantes.txt
```

Na primeira vez o script clona cada repositório; depois, `--atualizar` busca os commits novos. Para conferir o estado **no prazo**, e não o de hoje:

```bash
ferramentas/conferir-entregas.sh --projeto 1 --data 2026-05-15 ~/turmas/2026-estudantes.txt
```

A saída é uma linha por estudante:

```text
Estudante          Diário Testes   IA Fontes Avisos  Caderno Commits    Último Depois
ana-clara          CPTR        6   ok      1      0      5/5       7 2026-05-14      0
fernanda           CP.R        0   --      1      2      3/5       2 2026-05-15      3
```

| Coluna | Leitura |
|---|---|
| Diário | `C` contrato, `P` Portugol, `T` tabela de testes, `R` retrospectiva; `.` é "não encontrei" |
| Testes | linhas da tabela com a coluna *Saída obtida* preenchida |
| IA | a declaração de ferramentas e IA está preenchida no diário |
| Fontes | arquivos `.c` na pasta do projeto, incluídas as subpastas |
| Avisos | fontes que não compilam ou compilam com aviso; o detalhe vai para `~/turmas/atp-2026/erros-<estudante>-p<N>.txt` |
| Caderno | itens do Autoteste marcados no material daquele projeto |
| Commits | commits **do estudante** que tocaram a pasta do projeto |
| Último | data do último commit do estudante na pasta |
| Depois | commits do estudante que chegaram **depois** do prazo (só com `--data`) |

`Commits`, `Último` e `Depois` não contam os commits deste repositório — os que criaram e corrigiram os enunciados. Projeto que o estudante não tocou aparece com `0` e `--`. Para isso o script lê os commits da disciplina no clone em que ele próprio está; mantenha esse clone atualizado.

Três avisos sobre o que essa tabela é:

- **As colunas `Diário` e `Testes` são indício, não prova.** O script procura padrão de texto: contrato com algum campo preenchido, seção de Portugol não vazia, linha de retrospectiva que não seja a pergunta do modelo. Um `CPTR` só diz que há o que ler.
- **O script não executa nada do estudante.** Ele compila com `-c` e as opções do curso; não roda `make`, nem os programas. Rodar o programa é parte da passagem 3, com você presente.
- **Entrega incompleta não é erro.** O script só sai com código 1 quando um repositório não pôde ser lido — convite não aceito, ramo não publicado, pasta do projeto ausente.

`Avisos` maior que zero já responde um critério de aceitação de todos os projetos ("compila sem avisos") e a dimensão **C** da rubrica. `Commits` igual a 1 com `Último` na data do prazo responde a dimensão **compreensão** antes de você abrir o diário: não houve processo.

## 2. Passagem de leitura

Abra o diário e leia nesta ordem — ela vai do que é mais rápido de refutar para o que exige mais atenção:

1. **Contrato.** Entradas, saídas, restrições e casos-limite com valor concreto. Contrato vago torna a tabela de testes decorativa, porque não há o que testar. Dimensão *compreensão*.
2. **Tabela de testes.** Procure o que a coluna *Saída obtida* diz. Se ela repete a esperada em todas as linhas, trate como ausência de evidência: rode um caso você mesmo e compare. Confira se há caso-limite e caso adverso, não só o caminho feliz. Dimensão *testes*.
3. **Portugol.** Deve ser o algoritmo na notação do curso, não o C traduzido linha a linha. Portugol escrito depois do código tem uma assinatura clara: usa as estruturas de C e não trata os casos que o programa não trata. Dimensão *algoritmo*.
4. **Programa.** Leia procurando o que o contrato prometeu e o código não faz. Dimensões *algoritmo* e *C*.
5. **Retrospectiva e declaração de IA.** A pergunta "o que você consegue explicar sem consultar o material?" orienta o sorteio da passagem 3. Declaração ausente é item do checklist não cumprido; declaração honesta e detalhada não reduz nota alguma. Dimensão *comunicação*.
6. **Histórico.** `git log` da pasta do projeto, para ver se o diário acompanhou o trabalho ou foi escrito no fim:

   ```bash
   git -C ~/turmas/atp-2026/ana-clara log --format='%ad %s' --date=short \
       -- projetos/01-sequencia-e-expressoes
   ```

Dois sinais que mudam a ordem das coisas: **diário preenchido num único commit no dia do prazo** e **programa cuja sofisticação não aparece em lugar nenhum do diário**. Nenhum dos dois é prova de nada — ambos são motivo para que a arguição venha antes da nota.

## 3. Arguição

Cinco minutos, no horário de aula, com o programa rodando na máquina do estudante:

1. **Dois itens sorteados** do Autoteste do material daquele projeto, entre os que ele marcou no caderno. Peça a explicação com as palavras dele, não a resposta do material.
2. **Uma linha do programa**, escolhida por você: "o que acontece aqui se a entrada for zero?"
3. **Um caso de teste novo**, que você inventa na hora, dentro do contrato declarado. Ele roda e explica a saída.

O que diferencia os níveis da rubrica na dimensão *comunicação*: responder **4** é justificar a decisão e dizer o que aconteceria se fosse diferente; **2** é descrever o que o código faz sem explicar por quê; **1** é não sustentar a própria entrega. Código que o estudante não explica não recebe nota por existir — essa regra está dita a ele no [guia de entrega](entrega.md).

No Projeto 7 a arguição é maior e está no próprio enunciado: ele demonstra uma parte sorteada do sistema.

## 4. Registrar o feedback

O feedback vai numa **issue por projeto**, no repositório do estudante. Motivo: fica datada, fica no mesmo lugar da evidência, e o commit de correção pode citá-la. O estudante é notificado pelo GitHub e vê a pendência na aba *Issues*.

```bash
gh issue create --repo IFG-RSS/atp-2026-ana-clara \
    --title "Projeto 1 — feedback" --body-file ~/turmas/feedback-ana-clara-p1.md
```

Modelo do corpo:

```markdown
## Rubrica

| Dimensão | Nível | Observação |
|---|---:|---|
| compreensão | 3 | contrato completo; faltou dizer o que fazer fora dele |
| algoritmo | 4 | |
| C | 2 | compila com aviso de conversão em `cantina.c:14` |
| testes | 2 | só casos normais; falta limite e adverso |
| comunicação | 3 | explicou a expressão; não sustentou a escolha do tipo |

## Desafio individual

| Dimensão | Nível | Observação |
|---|---:|---|
| compreensão | 3 | contrato próprio da papelaria |
| algoritmo | 3 | |
| C | 4 | |
| testes | 2 | só casos normais |
| comunicação | 3 | |

## Para corrigir

1. Resolver o aviso `-Wconversion` da linha 14, sem remover a opção.
2. Acrescentar um caso-limite (desconto 100) e um adverso (recebido < total),
   com a saída realmente obtida.
3. Registrar no diário o bloco "Correção após feedback": defeito, causa,
   correção e teste que comprova.

Responda por commits que citem esta issue. Eu fecho quando a correção entrar.
```

Nos projetos 1 a 6 a issue leva as duas tabelas: a do projeto, que não considera o item do desafio, e a do desafio individual, que vale à parte (veja a [avaliação](avaliacao.md#desafios-individuais-de-transferência)). Nos projetos 0 e 7 só há a primeira; no Projeto 0, sem a linha *C*.

Duas regras para essa issue:

- **Sem dado pessoal e sem a nota final.** Níveis da rubrica, sim; matrícula, não; a nota é lançada no sistema institucional. A issue é parte do repositório, e repositório pode ser aberto ou arquivado depois.
- **Quem fecha é você**, quando a correção entra. Issue aberta é pendência visível para os dois lados.

## 5. Recuperação

A correção vem em **commits novos**, nunca sobrescrevendo a entrega: o histórico é que mostra a evolução. Junto, o estudante registra no diário o bloco com quatro campos — defeito, causa, correção e teste que comprova a mudança.

Para conferir só o que mudou desde o feedback:

```bash
git -C ~/turmas/atp-2026/ana-clara log --oneline --since=2026-05-20
git -C ~/turmas/atp-2026/ana-clara diff <sha-da-entrega>..HEAD -- projetos/01-sequencia-e-expressoes
```

Depois rode a passagem 1 outra vez no projeto: `Avisos` em zero é condição para aceitar.

Aceita a correção, reavalie a rubrica, registre os níveis novos num comentário da issue e feche-a. A nota nova **substitui** a da entrega, sem teto e sem média com a anterior; o mesmo vale para o desafio individual.

## 6. Prazo

O prazo de um projeto é a **última aula do intervalo daquele projeto** no [guia de avanço](guia-de-avanco.md) — Projeto 1 termina na aula 26, Projeto 2 na 44, e assim por diante. Publique as datas correspondentes na primeira aula do ano letivo; os estudantes anotam na coluna *Prazo* do quadro de acompanhamento.

Vale o último commit **enviado ao GitHub** até a data. É isso que `--data` confere: o script confere o estado daquele dia e conta, na coluna `Depois`, o que chegou depois. Commit posterior ao prazo não é entrega — é recuperação, e entra pelo caminho da seção 5.

A data gravada num commit é escolhida por quem o cria, então ela não prova quando o trabalho chegou. Com `--data`, o script consulta o **registro de envios** do repositório no GitHub (a aba *Activity*) e confere o commit em que o ramo padrão estava ao fim do dia do prazo, no horário de Brasília. Essa consulta usa o [GitHub CLI](https://cli.github.com) autenticado. Sem ele, ou se a consulta falhar, o script recorre à data do commit e marca o estudante com `*`: nessa linha, `Depois` é indício, e a conferência é sua, em `https://github.com/IFG-RSS/atp-2026-<rótulo>/activity`.

## 7. Da rubrica à nota

Cada projeto recebe cinco níveis de 0 a 4, somando no máximo 20 pontos; a nota do projeto é `soma / 20 × 10`. No Projeto 0, que não tem código, a dimensão *C* fica de fora e a nota é `soma / 16 × 10`.

| Parcela | Como se calcula |
|---|---|
| projetos 0 a 6 (45 %) | média simples das sete notas |
| desafios individuais (20 %) | média simples das seis notas, cada uma pela mesma rubrica |
| projeto integrador (25 %) | nota do Projeto 7 |
| diário, revisão e retrospectivas (10 %) | `5 × (itens sustentados / 41) + 5 × (média de comunicação / 4)` |

A [avaliação](avaliacao.md) é a referência dessas regras, inclusive da lista dos desafios individuais, que ficam dentro dos enunciados dos projetos 1 a 6.

Ao fim do ano letivo, arquive os repositórios em vez de apagá-los (veja [preparar a turma](turmas.md)): eles são a evidência da avaliação.
