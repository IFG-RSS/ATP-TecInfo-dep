# Guia de entrega

Este guia é para **você, estudante**. Ele responde três perguntas: o que entregar em cada projeto, como produzir cada peça da entrega e como saber que a entrega está completa antes do prazo.

Cada estudante trabalha em um **repositório próprio** na organização [IFG-RSS](https://github.com/IFG-RSS), criado pelo professor. O repositório da disciplina contém apenas enunciados e material de apoio; o seu trabalho fica no seu repositório.

Onde procurar o que não está aqui:

| Dúvida | Documento |
|---|---|
| comandos de git, erros de `push`, conflitos | [roteiro de git](guia-git.md) |
| o que estudar em cada aula e quando avançar | [guia de avanço](guia-de-avanco.md) |
| como a nota é formada e a rubrica | [avaliação](avaliacao.md) |
| o ciclo PBL e as posturas de trabalho | [guia PBL](guia-pbl.md) |
| sintaxe de C e checklist de compilação | [folha de apoio de C](../materiais/linguagem-c.md) |

<a id="preparação-uma-vez"></a>

## 1. Preparar o seu repositório (uma vez)

Informe ao professor o seu **usuário GitHub** pelo canal indicado por ele. O professor cria o seu repositório e convida você como colaborador.

1. **Aceite o convite**, pelo e-mail recebido ou em `https://github.com/IFG-RSS/atp-2026-<seu-nome>/invitations`. Enquanto não aceitar, você consegue até clonar, mas **não** consegue dar `push` — e trabalho que não chega ao GitHub não conta como entregue.

2. **Clone** o seu repositório e registre o repositório da disciplina como `upstream`, para receber enunciados corrigidos e material novo:

   ```bash
   git clone https://github.com/IFG-RSS/atp-2026-<seu-nome>.git
   cd atp-2026-<seu-nome>
   git remote add upstream https://github.com/IFG-RSS/ATP-TecInfo-dep.git
   ```

   Quem preferir SSH troca as URLs por `git@github.com:IFG-RSS/atp-2026-<seu-nome>.git` e `git@github.com:IFG-RSS/ATP-TecInfo-dep.git`.

3. **Identifique-se no git** com o e-mail da sua conta GitHub, senão os seus commits não ficam ligados a você. O passo está detalhado na seção 1 do [roteiro de git](guia-git.md).

4. **Confira que deu certo.** Os três comandos abaixo devem funcionar antes da sua primeira aula de código:

   ```bash
   git remote -v        # deve listar origin (o seu) e upstream (o da disciplina)
   make check           # compila os modelos sem nenhum aviso
   git log --oneline -1 # mostra o último commit vindo da disciplina
   ```

   Se `make check` imprimir qualquer aviso, o seu compilador ou a sua instalação estão diferentes do esperado: avise o professor antes de seguir.

O seu repositório é privado, mas o histórico do git é permanente e o repositório pode ser aberto, arquivado ou compartilhado depois. **Não inclua matrícula, e-mail, telefone, token ou senha** em nenhum arquivo.

<a id="organização-dos-arquivos"></a>

## 2. Onde cada arquivo fica

Tudo de um projeto fica na pasta daquele projeto, ao lado do enunciado. O caderno de estudos fica em `estudos/`. Nada fica na raiz.

```text
atp-2026-<seu-nome>/
├── projetos/
│   └── 01-sequencia-e-expressoes/
│       ├── README.md      enunciado — NÃO altere
│       ├── diario.md      você cria, a partir de modelos/diario.md
│       └── cantina.c      você cria, nome pedido pelo enunciado
├── estudos/
│   ├── <seu-usuario>.md   seu caderno, a partir de modelos/caderno.md
│   └── <seu-usuario>/     programas pedidos pelos itens do caderno
├── materiais/             material de estudo — NÃO altere
├── modelos/               modelos para copiar — NÃO altere
└── build/                 executáveis; já ignorado pelo git
```

Três regras que valem sempre:

- **Não altere enunciado nem material.** Se achar um erro neles, avise o professor; a correção vem pelo `upstream` (seção 12). Alterar cria conflito a cada atualização.
- **Copie os modelos, não edite no lugar.** `cp modelos/diario.md projetos/01-sequencia-e-expressoes/diario.md`.
- **Não versione executáveis nem arquivos `.o`.** Compile para `build/`, que o `.gitignore` já exclui. Se `git status` mostrar um executável, você compilou no lugar errado.

## 3. O que entregar em cada projeto

Toda entrega tem os mesmos **cinco artefatos**, mais o que o enunciado daquele projeto pedir a mais:

1. **`diario.md`** preenchido (seção 5);
2. **algoritmo em Portugol**, dentro do diário;
3. **programa em C** que compila sem avisos (seção 6);
4. **tabela de testes** com saída esperada e saída realmente obtida (seção 7);
5. **declaração de uso de ferramentas e IA**, no diário.

O que cada projeto pede, com os nomes de arquivo:

| Projeto | Arquivos de código | Artefato extra do enunciado |
|---|---|---|
| 0 — Pensar como quem programa | nenhum | fluxograma entrada–processamento–saída; três testes de mesa; reflexão |
| 1 — Cantina | `cantina.c` | tabela de tipos; ao menos **seis** testes; explicação de uma expressão |
| 2 — Triagem | `triagem.c` | tabela de decisão; matriz de testes; parecer de equidade sobre as regras |
| 3 — Painel | cinco programas incrementais | teste de mesa de um laço; painel final; desafio individual das alturas |
| 4 — Ferramentas | `ferramentas.h`, `ferramentas.c`, `testes.c` | programa anterior refatorado; diagrama simples das chamadas |
| 5 — Analisador | biblioteca de vetores, analisador e testes | testes de função; explicação visual de índice versus valor |
| 6 — Mapa de ocupação | `ocupacao.c` | tabela de testes; matriz desenhada; demonstração de um percurso |
| 7 — Sistema acadêmico | `sistema.c`, `estudante.h`, `estudante.c`, `turma.h`, `turma.c`, `testes.c` | backlog marcado; manual de uso; apresentação de 8 minutos |

Os nomes em `código` são **fixados pelo enunciado**: use exatamente esses. Onde o enunciado não fixa nome, escolha um que deixe a ordem clara e registre a escolha no diário — por exemplo `painel1.c` a `painel5.c` no Projeto 3, e `vetores.h`/`vetores.c`, `analisador.c` e `testes.c` no Projeto 5.

Os artefatos que não são código (fluxograma, tabela de decisão, matriz desenhada, diagrama de chamadas) podem ser **texto ou tabela dentro do `diario.md`**. Se preferir desenhar no papel, fotografe e versione a imagem na pasta do projeto, com nome descritivo.

Nos projetos 1 a 6, um dos itens do enunciado é o **desafio individual de transferência** — aplicar a técnica do projeto a um contexto diferente, sozinho e sem copiar o código. Os seis somam **20 % da nota final**, então vale saber qual é o seu: a lista está na [avaliação](avaliacao.md#desafios-individuais-de-transferência). Em geral o desafio pede um programa próprio; como o enunciado não fixa o nome, escolha um que diga o que é — `papelaria.c`, `margem.c`, `alturas.c` — e registre a escolha no diário.

## 4. Como trabalhar um incremento

Os enunciados são divididos em incrementos. Trabalhe **um por vez**, na ordem, e faça um commit ao fim de cada um. O ciclo completo:

```bash
git pull                                    # 1. traga o que está no GitHub
```

2. **Leia o incremento no enunciado** e, no `diario.md`, escreva o que já sabe, o que precisa saber e como vai investigar. Escrever antes de codificar é o que o PBL pede, e é avaliado.

3. **Estude** as seções do material indicadas na coluna *Leitura* do [guia de avanço](guia-de-avanco.md). Rode os exemplos do material: eles usam outro contexto de propósito, para ensinar a técnica sem entregar a solução.

4. **Escreva o contrato** no diário: entradas, saídas, restrições e casos-limite. Sem isso você não sabe o que testar.

5. **Escreva o Portugol e faça o teste de mesa** à mão, com um valor pequeno. Achar o erro no papel custa minutos; achar no código custa horas.

6. **Implemente em C** e compile sem avisos (seção 6).

7. **Execute os testes** e preencha a tabela com a saída **obtida**, não com a esperada (seção 7).

8. **Commite e envie:**

   ```bash
   git add projetos/01-sequencia-e-expressoes/cantina.c projetos/01-sequencia-e-expressoes/diario.md
   git commit -m "Adiciona cálculo de troco"
   git push
   ```

Ao terminar o último incremento, confira a lista **Posso avançar?** daquele projeto no guia de avanço antes de passar ao seguinte.

## 5. Como preencher o `diario.md`

O diário é a parte da entrega que mostra o seu raciocínio, e vale nota junto com a revisão e as retrospectivas. Copie o [modelo](../modelos/diario.md) e preencha **ao longo** do projeto, não na véspera.

Seção por seção:

**O que sabemos** — os dados do enunciado: quem usa, o que entra, o que sai, que regras valem. Só o que está escrito, sem suposição.

**O que precisamos saber** — as dúvidas reais, em forma de pergunta. "Como arredondar para duas casas?" é útil; "estudar C" não é.

**Hipóteses e plano de investigação** — o caminho que você vai tentar antes de ter certeza, e onde vai procurar (qual material, qual seção).

**Contrato** — os quatro campos, preenchidos com valor concreto:

```markdown
- entradas: quantidade (inteiro >= 0) e preço (real >= 0) de três itens; desconto (real, 0 a 100); valor recebido (real >= 0)
- saídas: subtotal, desconto em reais, total e troco, todos com duas casas
- restrições: assumir entradas dentro do contrato nesta etapa
- casos-limite: quantidade 0; desconto 0; desconto 100; valor recebido igual ao total
```

**Portugol** — o algoritmo na notação do curso (material 0, seção 5), não o código C traduzido.

**Casos de teste** — a tabela, preenchida como na seção 7.

**Retrospectiva** — responda às três perguntas do modelo com honestidade; "deu tudo certo" não é retrospectiva. A pergunta sobre o que você explica sem consultar o material é a que mais ajuda a perceber lacuna.

**Declaração de ferramentas e IA** — é a última seção do modelo; preencha sempre, mesmo que seja para dizer que não usou:

```markdown
## Ferramentas e IA

- Usei o compilador e o material do curso.
- Perguntei a uma IA o significado do aviso `-Wconversion` na linha 14; verifiquei
  no material 1, seção 8, e reescrevi a conversão com cast explícito.
- Não usei IA para escrever o algoritmo nem o Portugol.
```

A regra do curso é esta: ferramentas e IA podem explicar erros, sugerir testes ou revisar estilo; você declara o uso, verifica a resposta e **explica cada linha entregue**. Entregar o que você não sabe explicar é o pior resultado possível: o diário, os testes e o caderno pedem a sua explicação, e é ela que é avaliada.

## 6. Como compilar

Sempre com as opções do curso. Elas não são decoração: `-Wconversion` e `-Wextra` pegam exatamente os erros de tipo que mais aparecem nesta disciplina.

**Um arquivo só:**

```bash
mkdir -p build
gcc -std=c17 -Wall -Wextra -Wpedantic -Wconversion projetos/01-sequencia-e-expressoes/cantina.c -o build/cantina
./build/cantina
```

**Vários arquivos** (projetos 4, 5 e 7) — liste todos os `.c`, nunca os `.h`:

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic -Wconversion \
    projetos/04-funcoes/ferramentas.c projetos/04-funcoes/testes.c \
    -o build/testes_ferramentas
./build/testes_ferramentas
```

**O que fazer com um aviso.** Aviso não é erro para o compilador, mas é erro para a entrega: o critério de aceitação de todos os projetos diz "compila sem avisos". Leia a mensagem inteira, do arquivo e linha até o `[-Wnome-do-aviso]` no fim — é esse nome que você procura no material 1, seção 8. Não silencie o aviso removendo a opção; corrija a causa.

**Programa que não termina.** `Ctrl+C` interrompe. Em geral é laço cuja condição nunca fica falsa, ou `scanf` esperando entrada que não virá.

## 7. Como testar e registrar evidência

Todo projeto pede **três tipos de caso**, e a rubrica diferencia quem só testou o caminho feliz:

| Tipo | O que é | Exemplo no Projeto 1 |
|---|---|---|
| normal | uso típico, dentro do contrato | três itens com quantidades e preços comuns |
| limite | a fronteira exata do contrato | quantidade 0; desconto 0; desconto 100 |
| adverso | o que o contrato previu tratar | valor recebido menor que o total |

A tabela do diário tem cinco colunas, e a quarta é a que mais se falsifica sem perceber:

| Caso | Entrada | Saída esperada | Saída obtida | Situação |
|---|---|---|---|---|
| 1 normal | `2 5.00 / 3 2.50 / 1 8.00 / 10 / 50.00` | `subtotal 25.50 / desconto 2.55 / total 22.95 / troco 27.05` | idem | ok |
| 2 limite | desconto `0` | `total = subtotal` | `total 25.50` | ok |
| 3 limite | desconto `100` | `total 0.00 / troco = recebido` | `total 0.00 / troco 50.00` | ok |
| 4 adverso | recebido `10.00` para total `22.95` | mensagem de valor insuficiente | troco `-12.95` | **falhou** → corrigido no commit `a1b2c3d` |

**"Saída obtida" é o que o programa imprimiu de verdade.** Rode e copie da tela. Para não digitar a entrada toda vez, alimente o programa por `printf`, o que também deixa o teste repetível:

```bash
printf '2 5.00\n3 2.50\n1 8.00\n10\n50.00\n' | ./build/cantina
```

Caso que falhou **não** se apaga da tabela: marque como falhou e registre o commit que corrigiu. Tabela só com "ok" é menos convincente que uma que mostra um defeito encontrado e resolvido — e um dos campos da retrospectiva pergunta justamente qual defeito ensinou mais.

Nos projetos 4, 5 e 7, os testes são **um programa** com `assert`, em `testes.c`, sem `scanf`. O material 4, seção 6, mostra o formato. Um `assert` que passa não imprime nada; se o programa de testes rodou calado e terminou, passou.

<a id="caderno-de-estudos-individual"></a>

## 8. O caderno de estudos

Além do código dos projetos, você mantém no seu repositório o **caderno dos Autotestes** dos materiais:

```text
estudos/
├── <seu-usuario-github>.md    caderno copiado de modelos/caderno.md
└── <seu-usuario-github>/      programas pedidos pelos itens
    └── m5-a6.c
```

O arquivo leva o seu **usuário GitHub** no nome, nunca nome completo ou matrícula: é assim que o professor localiza o caderno. A correspondência entre usuário e estudante fica com o professor, fora do repositório.

São 41 itens, somando os oito materiais. Cada um pede a resposta com as suas palavras, um exemplo próprio e, quando o item pede um programa, o arquivo e a saída obtida:

```markdown
### A5.6 — escrever `contar_pares`

- **Resposta:** percorro o vetor e conto os elementos cujo resto na divisão por 2 é zero.
- **Exemplo próprio:** em `{7, 2, 9, 4}` a função devolve `2`.
- **Arquivo:** `estudos/<seu-usuario-github>/m5-a6.c`
- **Saída obtida:** `pares: 2`
```

As respostas prontas dos materiais ficam nos blocos **Respostas**, para você conferir **depois** de responder. Copiá-las não cumpre o item: o que se registra é a sua formulação e o seu exemplo.

Marque `[x]` só depois de preencher os três campos, e faça um commit a cada estudo. O histórico do arquivo é a evidência de que o trabalho foi distribuído ao longo das aulas:

```bash
git log --follow --format='%ad %an %s' --date=short -- estudos/<seu-usuario-github>.md
```

Confira a sua contagem por material e a compilação dos programas citados:

```bash
make estudos
```

O alvo conta os itens marcados e compila cada programa citado com as opções do curso (com `-c`, para aceitar trechos sem `main`). Caderno incompleto não é erro: aparece como progresso na tabela. Programa citado que falta, não compila ou compila com avisos **é** erro. Para conferir um caderno só:

```bash
sh ferramentas/conferir-estudos.sh estudos/<seu-usuario-github>.md
```

## 9. Ritmo de commits

- ao menos um commit ao fim de cada incremento;
- mensagens curtas que digam o que mudou: "Adiciona cálculo de troco", "Trata n = 0 na média";
- `git pull` antes de começar e `git push` ao terminar **cada** sessão de trabalho.

Por que o ritmo é avaliado: um repositório com um único commit gigante na véspera do prazo não mostra processo, e processo é o que o PBL avalia. O [roteiro de git](guia-git.md) tem a tabela de mensagens boas e ruins.

## 10. Prazo e checklist da entrega

A entrega é o **estado do seu repositório no GitHub** no prazo. Não há envio por e-mail nem formulário.

**Quando fecha.** O prazo de um projeto é a **última aula do intervalo daquele projeto** no [guia de avanço](guia-de-avanco.md): o Projeto 1 ocupa as aulas 9 a 26 e fecha na aula 26, o Projeto 2 fecha na aula 44, e assim por diante. O professor publica as datas correspondentes na primeira aula do ano letivo; anote-as na coluna *Prazo* do quadro de acompanhamento do guia de avanço.

**O que vale.** O último commit **enviado ao GitHub** até o prazo. Commit que ficou na sua máquina não conta, e o que chegar depois do prazo entra como recuperação (seção 11), não como entrega. Conta a hora em que o `git push` chegou ao GitHub, que fica registrada lá, e não a data escrita no commit. Por isso a data importa:

```bash
git log -1 --date=short --format='%ad %s'   # data e mensagem do último commit
git status -sb                              # "ahead" significa que falta push
```

**Se não vai dar.** Procure o professor **antes** do prazo, com o diário em mãos: a seção "Se você ficou para trás" do [guia de avanço](guia-de-avanco.md) diz por onde retomar. Depois do prazo, o que existe é recuperação.

Antes de fechar o projeto, percorra esta lista:

1. o programa compila **sem nenhum aviso** com as opções do curso;
2. o programa roda e produz a saída que o enunciado pede;
3. `diario.md` está completo: contrato, Portugol, tabela de testes com saída obtida e retrospectiva;
4. o artefato extra do projeto (tabela de tipos, tabela de decisão, diagrama, manual…) está entregue, conforme a tabela da seção 3;
5. os casos de teste cobrem normal, limite e adverso;
6. o uso de ferramentas e IA está declarado no diário;
7. no caderno em `estudos/`, os itens do Autoteste do material correspondente estão marcados e preenchidos;
8. `git status` não mostra nada pendente, e nenhum executável aparece nele;
9. **o último commit está no GitHub** — confira abrindo a página do seu repositório no navegador, não só no terminal;
10. opcional: marque a versão entregue com `git tag projeto-01 && git push --tags`.

O item 9 é o que mais falha. `git commit` grava na sua máquina; só `git push` publica. Para confirmar sem sair do terminal:

```bash
git status -sb     # "## main...origin/main" sem "ahead" significa tudo enviado
```

## 11. Depois do feedback

**Como o feedback chega.** O professor abre uma *issue* no seu repositório, uma por projeto, com o título `Projeto N — feedback`. Ela traz a rubrica preenchida, dimensão por dimensão, e a lista do que precisa mudar. Nos projetos 1 a 6 há uma segunda tabela, só do desafio individual, que é avaliado à parte. O GitHub avisa por e-mail, e a aba **Issues** do seu repositório é a sua lista de pendências: issue aberta é pendência, e quem fecha é o professor, quando aceita a correção.

**Como responder.** Não responda por comentário na issue: responda por **commits**, citando o número dela na mensagem, para que a correção fique ligada ao feedback.

```bash
git commit -m "Trata recebido menor que o total (#3)"
```

Correção não substitui a entrega anterior: vai em **commits novos**, para que o histórico mostre a evolução. Junto, registre no diário os quatro campos que a [avaliação](avaliacao.md) pede:

```markdown
## Correção após feedback

- **Defeito:** troco negativo quando o valor recebido é menor que o total.
- **Causa:** não havia verificação antes de calcular o troco.
- **Correção:** `if (recebido < total)` imprime mensagem e encerra sem calcular.
- **Teste que comprova:** caso 4 da tabela, que antes falhava e agora passa.
```

**O que muda na nota.** Quando o professor aceita a correção e fecha a issue, a rubrica é reavaliada e a nota nova **substitui** a anterior. Vale a pena corrigir.

Se você ficou para trás, a seção "Se você ficou para trás" do [guia de avanço](guia-de-avanco.md) diz por onde retomar. Procure o professor com o diário em mãos, não depois do prazo.

## 12. Receber atualizações do enunciado

Quando o professor corrigir um enunciado ou publicar material novo:

```bash
git fetch upstream
git merge upstream/main
git push
```

Como as pastas dos projetos e a pasta `estudos/` só recebem arquivos novos seus, o merge entra sem conflito com os enunciados — desde que você não tenha alterado enunciado ou material. Se aparecer conflito, veja a seção de conflitos do [roteiro de git](guia-git.md).

## 13. Erros que mais custam nota

| Erro | Consequência | Como evitar |
|---|---|---|
| commitar sem dar `push` | entrega não existe para o professor | `git status -sb` no fim de cada sessão |
| "saída obtida" preenchida com a esperada | testes sem evidência; a rubrica trata como ausente | rode o programa e copie da tela |
| só casos felizes na tabela | dimensão *testes* cai para 2 ou menos | um caso limite e um adverso por contrato |
| entregar com aviso de compilação | dimensão *C* cai; critério de aceitação não cumprido | compile com as opções do curso antes de commitar |
| diário preenchido na véspera | dimensão *compreensão* e o histórico não sustentam | preencha durante, commite a cada incremento |
| copiar as respostas do Autoteste | item não cumpre o que pede e não conta | responda primeiro, confira depois |
| executável versionado | repositório poluído; aparece na revisão | compile para `build/` e use `git add` por nome |
| e-mail errado no git | commits não ligados à sua conta; autoria não comprovada | seção 1 do [roteiro de git](guia-git.md) |
| alterar enunciado ou material | conflito em cada atualização do `upstream` | avise o erro ao professor; não edite |
| código que você não explica | diário e testes deixam de bater com o programa | declare o uso de IA e entenda cada linha |
