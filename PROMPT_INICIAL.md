# Mensagem para o agente que vai refazer a app

Dar ao agente acesso a esta pasta e enviar-lhe o texto abaixo.

---

Vais refazer em Flutter a app WaveSpot, que hoje existe em OutSystems 11. Tudo o que precisas está nesta pasta. Começa por ler o `HANDOVER.md` inteiro e ver as imagens em `capturas/`.

Como trabalhar:

1. Segue as fases da secção 16, por ordem. Não passes à seguinte sem os testes da atual a passar.
2. Faz primeiro a fase 1, o domínio em Dart puro, com testes que leem os ficheiros de `testes/`. Se um teste falhar, corrige o código e nunca o resultado esperado.
3. Quando o `HANDOVER.md` não chegar, lê o ecrã ou a ação em `referencia/` e o script em `referencia/js/`. É esse código que decide.
4. As regras da secção 3 não se negoceiam. As principais: a posição do utilizador nunca sai do telefone, não há modo escuro, tudo existe em português, inglês e espanhol, e as praias "Não identificada" ficam sempre visíveis.
5. Para as decisões da secção 18, usa a solução provisória indicada e deixa-a fácil de mudar. Não inventes endereços de servidor, domínios nem chaves.
6. Não copies o que está na secção 15.

No fim de cada fase diz o que ficou feito, que testes correste e com que resultado, e o que falta. Não digas que algo funciona sem o teres corrido.

Antes de escrever código, responde com o plano da fase 0 e da fase 1 e com as dúvidas que te impeçam de começar, se houver.
