# Avaliação

## Composição sugerida

| Evidência | Peso |
|---|---:|
| projetos 0 a 6 | 45% |
| desafios individuais de transferência | 20% |
| projeto integrador | 25% |
| diário, revisão e retrospectivas | 10% |

Os sete projetos de 0 a 6 têm **o mesmo peso** dentro dos 45 %, qualquer que seja a duração: a parcela é a média simples das sete notas.

## Desafios individuais de transferência

Os 20 % de desafios individuais **não são trabalho extra**: são itens que já estão nos enunciados, feitos sozinho, em que a técnica do projeto é aplicada a um contexto diferente daquele da situação-problema. A lista é fechada:

| Projeto | Desafio | Onde está no enunciado |
|---|---|---|
| 1 | papelaria com outros itens e taxa fixa, sem copiar o código | incremento 4, "Transferência" |
| 2 | margem de um produto em três faixas definidas por você | "Desafio inspirado em Farrer 1.12.4" |
| 3 | adaptar os indicadores a alturas | linha de entrega do enunciado |
| 4 | refatorar um projeto anterior com ao menos três funções | incremento 4 |
| 5 | contagens sobre uma frase lida com `fgets` | incremento 6 |
| 6 | tabela de frequências de uma pesquisa de 5 opções | incremento 5 |

São seis desafios, cada um valendo um sexto dos 20 % — cerca de 3,3 % da nota final. Cada desafio recebe a **mesma rubrica de 0 a 4** dos projetos, em uma linha própria da issue de feedback daquele projeto, e a nota dele é `soma / 20 × 10`. Para não contar duas vezes, o desafio **fica fora da nota do projeto**: a rubrica do projeto olha os demais itens do enunciado. O Projeto 0 não tem desafio porque é diagnóstico e ainda não há técnica a transferir; o Projeto 7 não tem porque ele é o próprio projeto integrador, avaliado nos 25 %.

O que se avalia é a **transferência**: contexto novo, contrato novo, código escrito outra vez. Entregar o programa do projeto com os nomes trocados não cumpre o desafio.

## Caderno de estudos

Os 41 itens de Autoteste dos materiais são registrados no caderno individual (`estudos/<usuario-github>.md`, veja o [guia de entrega](entrega.md#caderno-de-estudos-individual)) e integram os 10 % de diário, revisão e retrospectivas. Conferência em três camadas:

| Camada | O que verifica | Como |
|---|---|---|
| contagem | itens marcados por material e compilação dos programas citados | `make estudos` |
| autoria e ritmo | quem registrou e quando, ao longo das aulas | `git log --follow -- estudos/<usuario-github>.md` |
| compreensão | o estudante sustenta o que registrou | dois itens sorteados do material, explicados na entrega do projeto |

As respostas dos Autotestes estão publicadas nos materiais; por isso o caderno sozinho não comprova aprendizagem. A terceira camada é a que decide, e alimenta a dimensão **comunicação** da rubrica.

A nota dos 10 % tem duas metades:

```text
nota = 5 × (itens sustentados / 41) + 5 × (média de comunicação / 4)
```

- **itens sustentados** são os itens do caderno marcados e preenchidos; um item sorteado na arguição que o estudante não consegue explicar deixa de contar;
- **média de comunicação** é a média dos níveis da dimensão *comunicação* nos oito projetos.

## Rubrica comum (0 a 4)

| Dimensão | 4 | 3 | 2 | 1 | 0 |
|---|---|---|---|---|---|
| compreensão | requisitos e limites explícitos | requisitos centrais corretos | poucas lacunas | interpretação frágil | ausente |
| algoritmo | correto, finito e decomposto | correto no contrato | falhas localizadas | incompleto | ausente |
| C | compila sem avisos e é adequado | funciona nos casos centrais | parcial/avisos | erros recorrentes | não compila |
| testes | normais, limites e adversos | variedade adequada | só casos felizes | sem evidência clara | ausentes |
| comunicação | justifica e explica tudo | explica a solução | explica partes | não sustenta decisões | ausente |

## Da rubrica à nota

Cada entrega recebe os cinco níveis, que somam no máximo 20 pontos: a nota do projeto é `soma / 20 × 10`. Os pesos da composição se aplicam depois, sobre as notas já calculadas.

O **Projeto 0 não tem código**: nele a dimensão *C* não é pontuada, as outras quatro somam no máximo 16 pontos e a nota é `soma / 16 × 10`.

## Prazo, feedback e recuperação

O prazo de cada projeto é a **última aula do seu intervalo** no [guia de avanço](guia-de-avanco.md), e vale o último commit enviado ao GitHub até lá; o [guia de entrega](entrega.md#10-prazo-e-checklist-da-entrega) detalha a regra para o estudante.

O feedback chega em uma *issue* por projeto no repositório do estudante, com a rubrica preenchida e a lista do que corrigir. A resposta vai em **commits novos** que citam a issue, com o registro de defeito, causa, correção e teste que comprova a mudança — a recuperação acrescenta versão ao histórico, não apaga a anterior. Commit posterior ao prazo é recuperação, não entrega.

Na nota, a recuperação **substitui**: quando a correção é aceita e a issue é fechada, a rubrica é reavaliada e a nota nova entra no lugar da nota da entrega, sem teto e sem média com a anterior. O mesmo vale para o desafio individual.

A rotina de correção, com as três passagens e os comandos, está em [corrigir as entregas](correcao.md).
