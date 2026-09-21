# Grid e geração do lote

## A tabela (grid)

Com sessão e espécimes configurados, o comando de gerar o lote expande
automaticamente todas as linhas de leitura esperadas — por espécime, por
classe de tecido/referência — numa tabela editável, parecida com uma
planilha:

- **Edição célula a célula**, com validação visual de campo obrigatório
  vazio ou fora do esperado.
- **Preenchimento rápido** — aplique o mesmo valor a várias células de uma
  vez, sem copiar/colar linha por linha.
- **Pintura de linha por cor** — marque visualmente linhas já conferidas,
  do jeito que fizer sentido para o seu fluxo de trabalho.
- **Colunas reorganizáveis** — arraste para reordenar, oculte as que não
  usa no momento.
- **Dica de campo** — passe o mouse sobre o cabeçalho de uma coluna para
  ver a descrição daquele campo, sem precisar abrir o [Dicionário de
  campos](dicionario-de-campos.md) à parte.

Testado com lotes reais de até 10 mil linhas sem perda de fluidez.

## Painel de flags

Durante a revisão da tabela (ou já em campo, se preferir revisar linha por
linha), um painel visual, organizado por categoria, deixa marcar
observações de qualidade do tecido — presença de indumento denso, lâmina
bulada, nervuras proeminentes, entre outras — sem precisar navegar pelas
colunas manualmente.

## Gerando o lote

Ao gerar, você escolhe:

- **Incluir referências de sessão** (branco/preto/calibração) ou não —
  útil para reexecutar só o plano de espécimes sem duplicar referências já
  geradas numa rodada anterior.
- **Session ID desta execução** — manter o atual, gerar um novo agora, ou
  gerar **sem Session ID** (modo rascunho — veja [Sessão e cadastro de
  espécimes](sessao-e-especimes.md)).

Uma barra de progresso confirma quando o lote termina de ser montado.

## Exportando

A exportação gera dois arquivos, juntos: a configuração/receita do lote e a
tabela em si (CSV ou Excel). É a **tabela** que a [aba
Conversão](../aba-conversao/index.md) lê depois — sem precisar de nenhum
passo extra de conversão entre as duas abas.
