# Avaliação

## Composição sugerida

| Evidência | Peso |
|---|---:|
| projetos 0 a 6 | 45% |
| desafios individuais de transferência | 20% |
| projeto integrador | 25% |
| diário, revisão e retrospectivas | 10% |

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

Após feedback, a recuperação traz nova versão e um registro: defeito, causa, correção e teste que comprova a mudança.
