# Avaliação

## Composição sugerida

| Evidência | Peso |
|---|---:|
| projetos 0 a 6 | 45% |
| desafios individuais de transferência | 20% |
| projeto integrador | 25% |
| diário, revisão e retrospectivas | 10% |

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

São seis desafios, cada um valendo um sexto dos 20 % — cerca de 3,3 % da nota final. O Projeto 0 não tem desafio porque é diagnóstico e ainda não há técnica a transferir; o Projeto 7 não tem porque ele é o próprio projeto integrador, avaliado nos 25 %.

O que se avalia é a **transferência**: contexto novo, contrato novo, código escrito outra vez. Entregar o programa do projeto com os nomes trocados não cumpre o desafio.

## Caderno de estudos

Os 41 itens de Autoteste dos materiais são registrados no caderno individual (`estudos/<usuario-github>.md`, veja o [guia de entrega](entrega.md#caderno-de-estudos-individual)) e integram os 10 % de diário, revisão e retrospectivas. Conferência em três camadas:

| Camada | O que verifica | Como |
|---|---|---|
| contagem | itens marcados por material e compilação dos programas citados | `make estudos` |
| autoria e ritmo | quem registrou e quando, ao longo das aulas | `git log --follow -- estudos/<usuario-github>.md` |
| compreensão | o estudante sustenta o que registrou | dois itens sorteados do material, explicados na entrega do projeto |

As respostas dos Autotestes estão publicadas nos materiais; por isso o caderno sozinho não comprova aprendizagem. A terceira camada é a que decide, e alimenta a dimensão **comunicação** da rubrica.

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

## Prazo, feedback e recuperação

O prazo de cada projeto é a **última aula do seu intervalo** no [guia de avanço](guia-de-avanco.md), e vale o último commit enviado ao GitHub até lá; o [guia de entrega](entrega.md#10-prazo-e-checklist-da-entrega) detalha a regra para o estudante.

O feedback chega em uma *issue* por projeto no repositório do estudante, com a rubrica preenchida e a lista do que corrigir. A resposta vai em **commits novos** que citam a issue, com o registro de defeito, causa, correção e teste que comprova a mudança — a recuperação acrescenta versão, não substitui a anterior. Commit posterior ao prazo é recuperação, não entrega.

A rotina de correção, com as três passagens e os comandos, está em [corrigir as entregas](correcao.md).
