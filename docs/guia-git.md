# Roteiro de git para os estudantes

O git guarda o histórico do seu trabalho e é a forma de entregar os projetos. Este roteiro cobre o uso do dia a dia. A organização das pastas, o que entregar e o ritmo de commits estão no [guia de entrega](entrega.md).

Você não precisa decorar nada: volte a esta página quando travar. A tabela de [quando algo dá errado](#quando-algo-da-errado) resolve a maior parte dos casos.

## 1. Identificar-se (uma vez por computador)

O git assina cada commit com um nome e um e-mail. **Use o e-mail da sua conta GitHub**: é o que liga o commit à sua conta e comprova que o trabalho é seu.

```bash
git config --global user.name "Seu Nome"
git config --global user.email "seu-email-da-conta@exemplo.com"
```

Confira com `git config --global --list`. Se o e-mail estiver errado, os seus commits aparecem como de um autor desconhecido, e o seu [caderno de estudos](entrega.md#caderno-de-estudos-individual) não comprova a sua autoria.

Em computador de laboratório, compartilhado com outras turmas, troque `--global` por `--local` dentro da pasta do projeto, para não assinar com o seu nome o trabalho de quem usar a máquina depois.

## 2. Autenticar-se no GitHub (uma vez por computador)

Para enviar commits, o GitHub precisa saber que é você. Há dois caminhos; escolha **um**.

### HTTPS (recomendado para começar)

É o caminho mais simples e funciona em qualquer rede, inclusive atrás de firewall da escola.

Se o computador tiver o [GitHub CLI](https://cli.github.com) instalado, um comando resolve e guarda a credencial:

```bash
gh auth login
```

Escolha `GitHub.com`, protocolo `HTTPS` e autenticação pelo navegador.

Sem o GitHub CLI, o git vai pedir usuário e senha no primeiro `git push`. A "senha" **não** é a senha da sua conta: é um *personal access token*, criado em **Settings → Developer settings → Personal access tokens** no GitHub, com permissão de acesso aos seus repositórios. Trate o token como senha: não compartilhe, não cole em arquivo do projeto, não mande por mensagem. Se vazar, revogue na mesma página.

### SSH (alternativa)

Exige uma chave por computador. Gere a chave:

```bash
ssh-keygen -t ed25519 -C "seu-email-da-conta@exemplo.com"
```

Aceite o caminho sugerido e **defina uma passphrase**. Copie o conteúdo da chave **pública**:

```bash
cat ~/.ssh/id_ed25519.pub
```

No GitHub, vá em **Settings → SSH and GPG keys → New SSH key** e cole. Nunca mostre nem envie o arquivo sem `.pub`: ele é a chave privada.

Teste e, se usar macOS, guarde a passphrase no Keychain para não digitá-la a cada sessão:

```bash
ssh -T git@github.com
ssh-add --apple-use-keychain ~/.ssh/id_ed25519
```

No Linux, `ssh-add ~/.ssh/id_ed25519`. A chave fica carregada até você reiniciar; o erro `Permission denied (publickey)` quase sempre significa que ela saiu do agente e precisa ser carregada de novo.

## 3. Clonar o seu repositório

O professor cria o seu repositório e convida você; **aceite o convite** antes de tentar clonar, conforme o [guia de entrega](entrega.md#preparação-uma-vez). Depois:

```bash
git clone https://github.com/IFG-RSS/atp-2026-<seu-nome>.git
cd atp-2026-<seu-nome>
```

Quem escolheu SSH usa `git@github.com:IFG-RSS/atp-2026-<seu-nome>.git`.

Registre o repositório da disciplina como `upstream`, para receber correções e enunciados novos:

```bash
git remote add upstream https://github.com/IFG-RSS/ATP-TecInfo-dep.git
git remote -v
```

## 4. O ciclo de cada aula

Sempre na mesma ordem. São cinco passos.

```bash
# 1. traga o que já está no GitHub
git pull

# 2. edite, compile e teste
gcc -std=c17 -Wall -Wextra -Wpedantic -Wconversion projetos/01-sequencia-e-expressoes/cantina.c -o build/cantina

# 3. veja o que mudou
git status

# 4. registre a mudança
git add projetos/01-sequencia-e-expressoes/cantina.c
git commit -m "Adiciona cálculo de troco"

# 5. publique
git push
```

**Comece sempre pelo `git pull`.** Ele traz o que você enviou de outro computador e o que veio do `upstream`; pular esse passo é a causa mais comum de conflito.

**`git status` antes de `git add`.** Ele mostra o que você está a ponto de enviar e evita commitar executável ou arquivo temporário. Para ver as linhas que mudaram, `git diff`.

**Adicione por nome, não com `git add .`.** Assim você não envia por acidente o executável compilado nem arquivos de outra pasta.

**Faça `git push` ao fim de cada aula.** Trabalho que só existe na sua máquina não conta como entregue e se perde se o computador falhar.

### Mensagens de commit

Diga o que mudou, no presente, em poucas palavras:

| Boa | Ruim | Por quê |
|---|---|---|
| `Adiciona cálculo de troco` | `alterações` | não diz o que mudou |
| `Trata n = 0 na média` | `correção de bug` | qual bug? |
| `Separa leitura em função ler_nota` | `atualiza arquivo` | qual arquivo, e o que nele? |
| `Responde A3.4 no caderno` | `commit` | não diz nada |

Um commit por ideia. Se a mensagem precisa de "e", provavelmente são dois commits.

## 5. Ver o histórico

```bash
git log --oneline                    # lista resumida dos commits
git log --oneline -5                 # os cinco últimos
git show                             # o que entrou no último commit
git log --author="Seu Nome"          # só os seus commits
```

Para conferir o seu próprio caderno de estudos, como o professor vai fazer:

```bash
git log --follow --format='%ad %an %s' --date=short -- estudos/<seu-usuario-github>.md
```

A lista deve mostrar vários commits espalhados pelas aulas. Tudo num único commit na véspera do prazo mostra que o estudo não foi feito ao longo do curso.

## 6. Trazer atualizações da disciplina

Quando o professor corrigir um enunciado ou publicar material novo:

```bash
git fetch upstream
git merge upstream/main
git push
```

Se o merge parar com conflito, veja [conflitos](#conflitos).

<a id="quando-algo-da-errado"></a>

## 7. Quando algo dá errado

| Mensagem ou situação | O que significa | O que fazer |
|---|---|---|
| `Updates were rejected because the remote contains work that you do not have locally` | o GitHub tem commits que você não tem, em geral enviados de outro computador | `git pull`, resolva o que aparecer, `git push` |
| `CONFLICT (content): Merge conflict in ...` | as mesmas linhas mudaram em dois lugares | veja [conflitos](#conflitos) abaixo |
| `Permission denied (publickey)` | a chave SSH não está carregada no agente | `ssh-add ~/.ssh/id_ed25519` (ou use HTTPS) |
| `Authentication failed` no HTTPS | token errado, vencido ou revogado | gere outro token, ou `gh auth login` |
| `fatal: not a git repository` | você está fora da pasta do projeto | `cd` até a pasta clonada |
| `Please tell me who you are` | falta a identificação da seção 1 | configure `user.name` e `user.email` |
| commitei com o e-mail errado | o commit não fica ligado à sua conta | corrija a config e, se ainda não deu push, `git commit --amend --reset-author --no-edit` |
| commitei o executável sem querer | arquivo que não deve ser versionado | `git rm --cached build/cantina` e commite a remoção |
| quero descartar o que editei, antes de commitar | volta o arquivo ao último commit | `git restore caminho/do/arquivo` |
| commitei errado e ainda não dei push | refaz o último commit | `git reset --soft HEAD~1`, ajuste e commite de novo |
| não sei o que está acontecendo | — | `git status` explica a situação e sugere o próximo comando |

Dois comandos para evitar: `git push --force` e `git reset --hard`. Os dois apagam trabalho sem aviso e sem volta. Se achar que precisa de um deles, chame o professor.

### Conflitos

Conflito não é erro: é o git avisando que não sabe qual das duas versões manter. Ele marca o trecho no arquivo:

```text
<<<<<<< HEAD
    printf("Total: %.2f\n", total);
=======
    printf("Total a pagar: %.2f\n", total);
>>>>>>> upstream/main
```

Abra o arquivo, decida qual versão fica (ou escreva uma terceira), **apague as três linhas de marcação** e então:

```bash
git add caminho/do/arquivo
git commit
```

Confira que o programa ainda compila antes de dar push. Trabalhando sozinho, o conflito aparece quando você edita de dois computadores sem dar `push` no primeiro, ou ao trazer material novo do `upstream`. Para evitá-lo: `git pull` no começo de cada sessão e `git push` no fim.

## 8. Resumo

| Comando | Para que serve |
|---|---|
| `git clone <url>` | baixar o seu repositório pela primeira vez |
| `git pull` | trazer o que está no GitHub |
| `git status` | ver o que mudou e o que será commitado |
| `git diff` | ver as linhas que mudaram |
| `git add <arquivo>` | marcar o arquivo para o próximo commit |
| `git commit -m "mensagem"` | registrar a mudança no histórico |
| `git push` | enviar os commits para o GitHub |
| `git log --oneline` | ver o histórico |
| `git restore <arquivo>` | descartar edições não commitadas |

Não versione executáveis nem arquivos `.o`: compile para `build/`, que já é ignorado (veja o [guia de entrega](entrega.md#organização-dos-arquivos)).

Não coloque matrícula, e-mail, telefone, token ou senha em nenhum arquivo do repositório: o histórico do git é permanente.
