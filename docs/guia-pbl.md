# Guia PBL

## Ciclo de cada problema

1. **Problematizar:** compreender usuários, objetivo, entradas, saídas e restrições.
2. **Levantar hipóteses:** propor caminhos antes da exposição conceitual.
3. **Investigar:** estudar o conhecimento necessário ao incremento atual.
4. **Construir:** escrever Portugol, fazer teste de mesa e implementar em C.
5. **Validar:** confrontar o programa com exemplos, limites e critérios de aceitação.
6. **Refletir:** explicar decisões, dificuldades, feedback incorporado e próximo passo.

## Quatro posturas em cada incremento

Trabalhando sozinho, você assume as quatro em sequência. Vale nomear qual está exercendo:

- analista: explicita requisitos e casos de teste, antes de codificar;
- implementador: escreve o código;
- verificador: procura contraexemplos contra o próprio programa e registra evidências;
- relator: explica as decisões no `diario.md`.

A postura mais fácil de pular é a de verificador: quem acabou de escrever o código tende a testar só o caminho que imaginou. Trocar programas com um colega traz o contraexemplo que você não procuraria.

## Artefatos obrigatórios

- `diario.md`, baseado no [modelo](../modelos/diario.md);
- algoritmo em Portugol;
- código-fonte `.c` compilável;
- tabela de testes com resultados esperados e obtidos;
- retrospectiva curta e individual.

Organização das pastas, ritmo de commits e prazos estão no [guia de entrega](entrega.md).

## Mediação docente

Perguntas produtivas: “qual é o estado do programa neste ponto?”, “qual entrada derruba essa hipótese?”, “essas condições se sobrepõem?”, “o que se repete?” e “qual parte pode receber um nome e virar função?”. Use miniaulas quando a mesma necessidade aparecer em vários estudantes.

Ferramentas e IA podem explicar erros, sugerir testes ou revisar estilo. O estudante deve declarar o uso, verificar a resposta e explicar cada linha entregue.
