# Roteiro de retomada

Este roteiro é para **você, estudante**, que ainda não entregou os projetos, entregou parte deles ou quer refazer o que entregou. Ele é um passo a passo: siga na ordem, do começo ao fim, uma vez para preparar o repositório e depois uma vez **para cada projeto**.

O prazo novo está na mensagem do professor que acompanha este roteiro. **Todos os projetos, de 0 a 7, podem ser feitos ou refeitos**, e a nota da versão nova **substitui** a anterior. Refazer só melhora a sua nota.

Este roteiro não troca as regras: ele resume, em ordem de execução, o que está no [guia de entrega](entrega.md), no [roteiro de git](guia-git.md) e na [avaliação](avaliacao.md). Quando precisar do detalhe, o link está em cada passo.

## O que é avaliado, em uma tela

Cada projeto recebe nota de 0 a 4 em cinco dimensões. Saber o que cada uma olha diz onde gastar o seu tempo:

| Dimensão | O que o professor procura | Onde aparece |
|---|---|---|
| compreensão | contrato com entradas, saídas, restrições e casos-limite **com valores** | seção `## Contrato` do diário |
| algoritmo | solução correta, escrita em Portugol antes do código | seção `## Portugol` do diário |
| C | programa que compila **sem nenhum aviso** e faz o que o enunciado pede | arquivos `.c` e `.h` |
| testes | casos normal, limite e adverso, com a saída **realmente obtida** | seção `## Casos de teste` do diário |
| comunicação | você explica, com as suas palavras, o que entregou | arguição presencial |

Três coisas valem nota e são as mais esquecidas:

- o **desafio individual** dos projetos 1 a 6, que soma 20 % da nota final (passo 7);
- o **caderno de estudos**, com os 41 itens de Autoteste (parte B);
- a **arguição**: cinco minutos, presencial, com o seu programa rodando. Código que você não sabe explicar não recebe nota por existir.

## Parte A — Preparar o repositório (uma vez)

Se você já clonou e já consegue dar `git push`, faça só os passos A4 e A5.

**A1. Aceite o convite.** Abra `https://github.com/IFG-RSS/atp-2026-<seu-nome>/invitations` ou o e-mail do GitHub. Sem aceitar, o `git push` é recusado e nada do que você fizer chega ao professor.

**A2. Clone o seu repositório e registre o da disciplina:**

```bash
git clone https://github.com/IFG-RSS/atp-2026-<seu-nome>.git
cd atp-2026-<seu-nome>
git remote add upstream https://github.com/IFG-RSS/ATP-TecInfo-dep.git
```

**A3. Identifique-se no git**, com o e-mail da sua conta GitHub (seções 1 e 2 do [roteiro de git](guia-git.md)):

```bash
git config --global user.name "Seu Nome"
git config --global user.email "seu-email-da-conta@exemplo.com"
```

**A4. Traga a versão atual dos enunciados e dos modelos.** O modelo do diário mudou: agora ele já vem com a seção `## Ferramentas e IA`.

```bash
git pull
git fetch upstream
git merge upstream/main
git push
```

**A5. Confira o ambiente.** Os dois comandos devem terminar sem nenhum aviso:

```bash
make check
git remote -v
```

**Trabalhe pelo terminal, não pelo botão "Add files via upload" do site.** O upload joga tudo num commit só, e o histórico de commits é parte do que se avalia: ele mostra que o trabalho foi feito aos poucos, por você.

## Parte B — O caderno de estudos (uma vez, e depois a cada projeto)

**B1. Crie o seu caderno a partir do modelo.** O nome do arquivo é o seu **usuário GitHub**, não o seu nome:

```bash
mkdir -p estudos
cp modelos/caderno.md estudos/<seu-usuario-github>.md
```

**B2. Para cada item do Autoteste**, preencha os campos do item e só então troque `- [ ]` por `- [x]` na lista do material. Item sem `[x]` não é contado; item com `[x]` e campos vazios não se sustenta na arguição.

```markdown
- [x] **A1.5** 200 minutos em horas e minutos

### A1.5 — 200 minutos em horas e minutos

- **Resposta:** divido por 60 para ter as horas e uso o resto para os minutos.
- **Exemplo próprio:** 135 minutos dão 2 horas e 15 minutos.
- **Arquivo:** `estudos/<seu-usuario-github>/m1-a5.c`
- **Saída obtida:** `3 h 20 min`
```

**B3. Responda antes de olhar a resposta do material.** As respostas publicadas servem para conferir. Na arguição, dois itens marcados são sorteados e você explica com as suas palavras; item que você não explica deixa de contar.

**B4. Confira a contagem:**

```bash
make estudos
```

Detalhes na [seção 8 do guia de entrega](entrega.md#caderno-de-estudos-individual).

## Parte C — Um projeto, do começo ao fim

Repita os passos de 1 a 10 para cada projeto, **na ordem dos projetos**: eles se apoiam uns nos outros. Os exemplos abaixo usam o Projeto 1; troque a pasta e os nomes de arquivo conforme a tabela do passo 5.

### Passo 1 — Leia o enunciado e o material

Leia o `README.md` da pasta do projeto inteiro, até a linha **Entrega**, e as seções do material indicadas no [guia de avanço](guia-de-avanco.md). **Não altere o `README.md` nem os materiais**: se achar um erro, avise o professor.

### Passo 2 — Crie o diário a partir do modelo

```bash
cp modelos/diario.md projetos/01-sequencia-e-expressoes/diario.md
```

O arquivo se chama exatamente `diario.md` e fica dentro da pasta do projeto. Vale também para o **Projeto 0**, que não tem código: nele o diário é a entrega.

**Mantenha os títulos do modelo como estão**, um por linha, começando com `## `:

```text
## O que sabemos
## O que precisamos saber
## Hipóteses e plano de investigação
## Contrato
## Portugol
## Casos de teste
## Retrospectiva
## Ferramentas e IA
```

A conferência automática procura esses títulos. Diário com seções numeradas, com outros títulos ou em texto corrido aparece como vazio, mesmo que o conteúdo esteja bom. Se você já tem um diário em outro formato, copie o modelo e mova o seu texto para dentro das seções certas.

**Não escreva nome completo, turma, matrícula, e-mail ou telefone** no diário nem em nenhum outro arquivo: o histórico do git é permanente.

### Passo 3 — Preencha o começo do diário antes de programar

- **O que sabemos:** só o que está no enunciado.
- **O que precisamos saber:** as suas dúvidas, em forma de pergunta.
- **Hipóteses e plano de investigação:** o que você vai tentar e onde vai procurar.
- **Contrato:** os quatro campos, na mesma linha do rótulo e com valores concretos:

```markdown
## Contrato

- entradas: quantidade (inteiro >= 0) e preço (real >= 0) de três itens; desconto (real, 0 a 100); valor recebido (real >= 0)
- saídas: subtotal, desconto em reais, total e troco, com duas casas
- restrições: entradas fora do contrato recebem mensagem e o programa encerra
- casos-limite: quantidade 0; desconto 0; desconto 100; valor recebido igual ao total
```

### Passo 4 — Escreva o Portugol e faça o teste de mesa

Na seção `## Portugol`, escreva o algoritmo na notação do Material 0, **antes** do código C. Portugol escrito depois, traduzindo o C linha a linha, é fácil de reconhecer e não conta como algoritmo. Faça um teste de mesa à mão com um valor pequeno.

### Passo 5 — Programe com os nomes de arquivo pedidos

| Projeto | Arquivos de código |
|---|---|
| 0 | nenhum |
| 1 | `cantina.c` |
| 2 | `triagem.c` |
| 3 | cinco programas, por exemplo `painel1.c` a `painel5.c` |
| 4 | `ferramentas.h`, `ferramentas.c`, `testes.c` |
| 5 | `vetores.h`, `vetores.c`, `analisador.c`, `testes.c` |
| 6 | `ocupacao.c` |
| 7 | `sistema.c`, `estudante.h`, `estudante.c`, `turma.h`, `turma.c`, `testes.c` |

Faça **todos os incrementos** do enunciado, um por vez, e confira os **critérios de aceitação**. Além do código, cada projeto pede um artefato extra (tabela de tipos, tabela de decisão, diagrama de chamadas, manual…): a lista está na [seção 3 do guia de entrega](entrega.md#3-o-que-entregar-em-cada-projeto), e ele pode ser texto ou tabela dentro do diário.

Use apenas o que os materiais ensinam até aquele projeto. Se usar um recurso que ainda não foi estudado, você vai precisar explicá-lo na arguição.

### Passo 6 — Compile sem nenhum aviso

```bash
mkdir -p build
gcc -std=c17 -Wall -Wextra -Wpedantic -Wconversion projetos/01-sequencia-e-expressoes/cantina.c -o build/cantina
```

Nos projetos com vários arquivos, liste todos os `.c` (nunca os `.h`):

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic -Wconversion \
    projetos/04-funcoes/ferramentas.c projetos/04-funcoes/testes.c -o build/testes_ferramentas
```

Se o compilador imprimir **qualquer** linha, a entrega não está pronta. Leia a mensagem até o `[-Wnome-do-aviso]` no fim e corrija a causa; não retire as opções. Confira também que **cada** arquivo `.c` da pasta compila, inclusive os que você não usa mais — apague o que sobrou.

### Passo 7 — Faça o desafio individual (projetos 1 a 6)

O desafio é um **programa novo**, em contexto diferente do projeto, com contrato próprio e testes próprios. Proposta em texto ou só em Portugol não cumpre; o programa do projeto com os nomes trocados também não.

| Projeto | Desafio | Arquivo sugerido |
|---|---|---|
| 1 | papelaria com outros itens e taxa fixa | `papelaria.c` |
| 2 | margem de um produto em três faixas definidas por você | `margem.c` |
| 3 | os indicadores do painel aplicados a alturas | `alturas.c` |
| 4 | um projeto anterior refatorado com ao menos três funções | por exemplo `cantina_funcoes.c` |
| 5 | contagens sobre uma frase lida com `fgets` | `frase.c` |
| 6 | tabela de frequências de uma pesquisa de 5 opções | `pesquisa.c` |

Ponha o arquivo na pasta do projeto e registre no diário, depois da tabela de testes do projeto, um bloco com o contrato e os testes do desafio. Ele é avaliado à parte, com a mesma rubrica.

### Passo 8 — Teste e registre a saída obtida

Rode o programa e copie da tela o que ele imprimiu. Para repetir um teste sem digitar tudo de novo:

```bash
printf '2 5.00\n3 2.50\n1 8.00\n10\n50.00\n' | ./build/cantina
```

A tabela usa barras verticais e tem cinco colunas, com pelo menos um caso **normal**, um **limite** e um **adverso**:

```markdown
## Casos de teste

| Caso | Entrada | Saída esperada | Saída obtida | Situação |
|---|---|---|---|---|
| 1 normal | `2 5.00 / 3 2.50 / 1 8.00 / 10 / 50.00` | total 22.95, troco 27.05 | total 22.95, troco 27.05 | ok |
| 2 limite | desconto `100` | total 0.00 | total 0.00 | ok |
| 3 adverso | recebido `10.00` para total 22.95 | mensagem de valor insuficiente | troco -12.95 | falhou, corrigido |
```

- Coluna **Saída obtida** vazia, com "pendente" ou com "preencher depois" é teste sem evidência.
- Caso que falhou **fica na tabela**, marcado como falhou e com a correção. Isso vale mais do que uma tabela só com "ok".
- Nos projetos 4, 5 e 7 há também o `testes.c`, com `assert` e sem `scanf`. Compile, rode e registre no diário o comando usado e o resultado.

### Passo 9 — Feche o diário

- **Retrospectiva:** responda às três perguntas do modelo, com fatos deste projeto. O diário tem que descrever o programa que está no repositório: se o programa mudou, atualize o diário.
- **Ferramentas e IA:** preencha sempre, mesmo que seja "não usei". Diga para que usou, o que conferiu e o que escreveu sozinho, **inclusive sobre o código**. Declarar o uso não tira nota; não saber explicar o que entregou, tira.

```markdown
## Ferramentas e IA

- Usei o compilador e o Material 1.
- Perguntei a uma IA o que significa o aviso `-Wconversion` da linha 14, conferi no
  Material 1, seção 8, e reescrevi a conversão.
- O algoritmo, o Portugol e o código são meus.
```

### Passo 10 — Envie e confira

Faça commits pequenos ao longo do trabalho, um por incremento, e não um só no fim:

```bash
git add projetos/01-sequencia-e-expressoes/diario.md projetos/01-sequencia-e-expressoes/cantina.c
git commit -m "Adiciona cálculo de troco"
git push
```

Antes de dar o projeto por entregue:

```bash
git status -sb
```

A primeira linha não pode conter `ahead`, e não pode haver arquivo pendente nem executável listado. Depois **abra o seu repositório no navegador** e confira que os arquivos estão lá. Vale a hora em que o `git push` chegou ao GitHub.

## Lista de conferência por projeto

Marque cada linha antes de passar ao projeto seguinte:

1. `diario.md` existe na pasta do projeto, com esse nome e com os títulos `## ` do modelo;
2. o contrato tem os quatro campos preenchidos na própria linha;
3. a seção `## Portugol` tem o algoritmo;
4. a tabela de testes tem casos normal, limite e adverso, todos com saída obtida;
5. a retrospectiva responde às três perguntas;
6. a seção `## Ferramentas e IA` está preenchida;
7. os arquivos de código têm os nomes pedidos e **todos** compilam sem aviso;
8. todos os incrementos do enunciado e o artefato extra estão entregues;
9. nos projetos 1 a 6, o desafio individual tem programa, contrato e testes;
10. os itens do Autoteste daquele material estão respondidos e marcados com `[x]` no caderno;
11. o `README.md` do projeto e os materiais não foram alterados;
12. não há nome completo, turma, matrícula, e-mail ou telefone em nenhum arquivo;
13. `git status -sb` não mostra nada pendente e o trabalho aparece no GitHub.

## Problemas que já apareceram nas entregas

| Problema | Consequência | Correção |
|---|---|---|
| diário com outro nome (`diario.mb`) ou ausente | o projeto aparece sem diário | `git mv` para `diario.md`; no Projeto 0, criar o diário |
| diário sem os títulos `## ` do modelo | as seções aparecem vazias | copiar o modelo e mover o texto para as seções |
| tabela de testes sem barras `\|` ou sem saída obtida | testes sem evidência | refazer a tabela no formato do passo 8, rodando o programa |
| contrato, Portugol ou testes ausentes | dimensões *compreensão*, *algoritmo* e *testes* caem | passos 3, 4 e 8 |
| programa com erro ou aviso de compilação | dimensão *C* cai e o critério de aceitação não é cumprido | passo 6 |
| desafio individual ausente ou só em texto | parte dos 20 % fica zerada | passo 7 |
| caderno inexistente, sem `[x]` ou ainda com `seu-usuario` no título e nos caminhos | nenhum item contado; programa citado não é encontrado | parte B |
| resposta do caderno que não responde à pergunta do material | o item não se sustenta na arguição | reler a pergunta no Autoteste do material antes de responder |
| arquivo `.h` com o conteúdo do `.c` (ou o contrário) | o projeto inteiro deixa de compilar | abrir cada arquivo no navegador depois do `push` e compilar tudo de novo |
| linha de teste marcada "ok" para algo que o programa não faz | a tabela perde a credibilidade toda | só registrar o que você rodou |
| seção de ferramentas e IA vazia | item da entrega não cumprido | passo 9 |
| enunciado (`README.md`) alterado | conflito nas atualizações; a referência de correção é a do curso | `git checkout upstream/main -- projetos/<pasta>/README.md` e novo commit |
| diário descreve arquivos ou menus que o programa não tem | a leitura não se sustenta na arguição | atualizar o diário depois de mudar o programa |
| tudo enviado de uma vez por upload | o histórico não mostra processo | trabalhar pelo terminal, com um commit por incremento |
| dado pessoal no diário | fica no histórico para sempre | remover agora e não repetir |

## Se você já entregou e vai refazer

Não apague o repositório nem reescreva o histórico: corrija em **commits novos**, por cima do que já existe. Quando o professor abrir a issue de feedback do projeto, responda citando o número dela na mensagem do commit e registre no diário o bloco `## Correção após feedback` (defeito, causa, correção e teste que comprova), como está na [seção 11 do guia de entrega](entrega.md#11-depois-do-feedback).

## Se travar

Procure o professor **antes** do prazo, com o diário aberto e a mensagem de erro copiada. A tabela "quando algo dá errado" do [roteiro de git](guia-git.md) resolve a maior parte dos problemas de `push`.
