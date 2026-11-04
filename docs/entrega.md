# Guia de entrega

Cada equipe trabalha em um **repositório próprio** na organização [IFG-RSS](https://github.com/IFG-RSS), criado pelo professor. Este repositório contém apenas enunciados e material de apoio; o trabalho da equipe fica no repositório da equipe.

## Preparação (uma vez por equipe)

Informe ao professor o seu **usuário GitHub** pelo canal indicado por ele. O professor cria o repositório da equipe e convida cada integrante como colaborador.

1. Aceite o convite do GitHub, pelo e-mail recebido ou em `https://github.com/IFG-RSS/atp-2026-<equipe>/invitations`. Sem aceitar, você não consegue dar `push`.
2. Clone o repositório da equipe e registre **este** repositório como `upstream`, para receber enunciados corrigidos e material novo:

   ```bash
   git clone https://github.com/IFG-RSS/atp-2026-<equipe>.git
   cd atp-2026-<equipe>
   git remote add upstream https://github.com/IFG-RSS/ATP-TecInfo-dep.git
   ```

   Quem preferir SSH troca as URLs por `git@github.com:IFG-RSS/atp-2026-<equipe>.git` e `git@github.com:IFG-RSS/ATP-TecInfo-dep.git`. O [roteiro de git](guia-git.md) explica como se identificar, autenticar e resolver os erros mais comuns.

3. Crie `EQUIPE.md` na raiz a partir do [modelo](../modelos/equipe.md).

O repositório da equipe é privado, mas o histórico do git é permanente e o repositório pode ser aberto, arquivado ou compartilhado depois. Não inclua matrícula, e-mail, telefone ou qualquer dado pessoal além do nome.

## Organização dos arquivos

Tudo de um projeto fica na própria pasta do projeto, ao lado do enunciado:

```text
projetos/01-sequencia-e-expressoes/
├── README.md     enunciado (não altere)
├── diario.md     copiado de modelos/diario.md
└── cantina.c     programa pedido na entrega
```

Use os nomes de arquivo indicados na seção **Entrega** de cada enunciado. Projetos com várias partes (4 e 7) mantêm `.h`, `.c` e `testes.c` na mesma pasta. Portugol, tabela de testes e retrospectiva ficam no `diario.md`.

Não versione executáveis nem arquivos `.o`. Compile para `build/`, que já é ignorado:

```bash
mkdir -p build
gcc -std=c17 -Wall -Wextra -Wpedantic -Wconversion projetos/01-sequencia-e-expressoes/cantina.c -o build/cantina
./build/cantina
```

Com vários arquivos, liste todos os `.c`:

```bash
gcc -std=c17 -Wall -Wextra -Wpedantic -Wconversion projetos/04-funcoes/ferramentas.c projetos/04-funcoes/testes.c -o build/testes_ferramentas
./build/testes_ferramentas
```

## Caderno de estudos (individual)

As entregas de projeto são da equipe; os **Autotestes dos materiais são individuais**. Cada integrante mantém o seu caderno no repositório da equipe:

```text
estudos/
├── <usuario-github>.md       caderno copiado de modelos/caderno.md
└── <usuario-github>/         programas pedidos pelos itens
    └── m5-a6.c
```

Um arquivo por pessoa evita conflito de merge quando a turma trabalha na mesma aula. O nome do arquivo é o **usuário GitHub**, nunca nome completo ou matrícula. A correspondência entre usuário e estudante fica com o professor, fora do repositório.

São 41 itens, somando os oito materiais. Cada um pede a resposta com as suas palavras, um exemplo próprio e, quando o item pede um programa, o arquivo e a saída obtida:

```markdown
### A5.6 — escrever `contar_pares`

- **Resposta:** percorro o vetor e conto os elementos cujo resto na divisão por 2 é zero.
- **Exemplo próprio:** em `{7, 2, 9, 4}` a função devolve `2`.
- **Arquivo:** `estudos/<usuario-github>/m5-a6.c`
- **Saída obtida:** `pares: 2`
```

As respostas prontas dos materiais ficam nos blocos **Respostas**, para você conferir depois de responder. Copiá-las não cumpre o item: o que se registra é a sua formulação e o seu exemplo.

Faça um commit a cada estudo, com a sua própria conta. O histórico do arquivo é a evidência de que o trabalho foi distribuído ao longo das aulas:

```bash
git log --follow --format='%ad %an %s' --date=short -- estudos/<usuario-github>.md
```

Para conferir a contagem por material e compilar os programas citados:

```bash
make estudos
```

O alvo lê todos os cadernos em `estudos/`, conta os itens marcados e compila cada programa citado com as opções do curso (usando `-c`, para aceitar trechos sem `main`). Caderno incompleto não é erro: aparece como progresso na tabela. Programa citado que falta, não compila ou compila com avisos é erro. Para conferir um caderno só:

```bash
sh ferramentas/conferir-estudos.sh estudos/<usuario-github>.md
```

## Ritmo de commits

- ao menos um commit ao fim de cada incremento;
- mensagens curtas que digam o que mudou: "Adiciona cálculo de troco", "Trata n = 0 na média";
- todos os integrantes aparecem no histórico;
- `git pull` antes de começar e `git push` ao terminar cada sessão.

## Entrega de um projeto

A entrega é o estado do repositório da equipe no prazo. Antes do prazo, confira:

1. o programa compila sem avisos com as opções do curso;
2. `diario.md` está completo, com casos de teste (saída esperada e obtida) e retrospectiva;
3. cada integrante marcou e preencheu, no seu caderno em `estudos/`, os itens do Autoteste do material correspondente;
4. o uso de ferramentas e IA está declarado no diário;
5. o último commit está no GitHub;
6. opcional: marque a versão entregue com `git tag projeto-01` e `git push --tags`.

Correções após feedback vão em novos commits, com o registro pedido na [avaliação](avaliacao.md): defeito, causa, correção e teste que comprova a mudança.

## Atualizações do enunciado

Quando este repositório mudar, traga as alterações para o da equipe:

```bash
git fetch upstream
git merge upstream/main
git push
```

Como as pastas dos projetos e a pasta `estudos/` só recebem arquivos novos da equipe, o merge entra sem conflito com os enunciados.
