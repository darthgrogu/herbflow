# Grid, validação e lote

## A tabela (grid)

Com sessão e espécimes configurados, o painel **Gerar lote** expande
automaticamente todas as linhas de leitura esperadas — por espécime, por
classe de tecido/referência — numa tabela editável, parecida com uma
planilha:

- **Edição célula a célula**, com validação visual de campo obrigatório vazio
  ou fora do formato esperado (ver [Validação](#validacao-o-app-mostra-o-que-esta-errado-antes-de-exportar)).
- **Preenchimento rápido** — aplique o mesmo valor a várias células de uma vez,
  sem copiar/colar linha por linha.
- **Pintura de linha por cor** — marque visualmente linhas já conferidas, do
  jeito que fizer sentido para o seu fluxo de trabalho (botão **Pintar**).
- **Colunas reorganizáveis** — arraste para reordenar, oculte as que não usa
  no momento (ou configure em **Campos do grid**).
- **Dica de campo** — passe o mouse sobre o cabeçalho de uma coluna para ver a
  descrição daquele campo, sem precisar abrir o [Dicionário de
  campos](dicionario-de-campos.md) à parte.
- **Ações sobre linhas selecionadas**: **Flags…**, **Atualizar filenames**,
  **Atribuir Session ID…**, **Pintar** e **Excluir linhas**. E, para
  acrescentar uma leitura avulsa sem regerar o lote, **Inserir linha(s)**.

Testado com lotes reais de até 10 mil linhas sem perda de fluidez.

## Validação: o app mostra o que está errado antes de exportar

A exportação deixou de ser o lugar de descobrir problemas. O grid confere a
tabela **enquanto você trabalha**:

- **Célula em vermelho** — erro: algo que impediria a exportação (por exemplo,
  `projectId` vazio, `backgroundClass` vazio numa leitura de espécime,
  `filename_prefix` repetido, ou um `measurementIndex` que não é número
  inteiro). Leituras de **referência** (branco/preto/calibração) são isentas
  dos campos de espécime.
- **Célula em âmbar** — aviso: não impede, mas vale conferir (por exemplo, um
  `herbariumCode` fora do padrão de sigla do Index Herbariorum, ou um número
  ou data fora do formato).
- **Número da linha colorido** — como as células com problema costumam ficar
  fora da área visível, o **número da linha** também leva a cor do pior
  problema dela (vermelho forte para erro, âmbar para aviso).
- **Barra de status** — mostra "N erro(s), N aviso(s)". **Clique** nessa
  contagem para ir ao próximo problema (erros antes de avisos): o grid rola
  até a célula, inclusive na horizontal, e mostra o motivo na barra.
- **Destacar problemas no grid** — caixa na barra do grid para ligar/desligar
  a pintura.

Uma leitura **ainda sem arquivo do equipamento** não é erro — durante a coleta
isso é normal. Quem mostra esse andamento é a [pasta de trabalho](pasta-de-trabalho.md).

## Painel de flags

Durante a revisão da tabela (ou já em campo, se preferir revisar linha por
linha), um painel visual, organizado por categoria, deixa marcar observações de
qualidade do tecido — presença de indumento denso, lâmina bulada, nervuras
proeminentes, entre outras — sem precisar navegar pelas colunas manualmente.
Você pode favoritar as flags que mais usa (★).

## Gerando o lote

No painel **Gerar lote**, o botão **Gerar lote…** abre as opções:

- **Incluir as referências de abertura e fechamento da sessão** — desligue para
  reexecutar só o plano dos espécimes sem duplicar as referências já geradas
  numa rodada anterior.
- **Session ID desta execução** — manter o atual, gerar um novo agora, ou
  **gerar sem Session ID** (preencher depois; ver [Sessão e cadastro de
  espécimes](sessao-e-especimes.md)).

Uma prévia mostra quantas linhas serão adicionadas, e uma barra de progresso
confirma quando o lote termina de ser montado.

## Salvando o trabalho

- **💾 Salvar** grava a tabela em **CSV** ou **Excel (.xlsx)** — na primeira vez
  o app pergunta o formato e o caminho; depois grava direto no mesmo arquivo.
  Os dois formatos funcionam igual na hora de exportar.
- **Salvar como…** salva com outro nome, em outra pasta ou em outro formato.
  Em outra pasta, ela passa a ser a **pasta de trabalho**: as fotos vão junto e
  o app pergunta se deve **copiar as leituras** da pasta anterior (os originais
  ficam onde estão e nada que já exista no destino é sobrescrito).
- **Abrir tabela** reabre uma tabela que este app já salvou. O HerbFlow
  **lembra a última tabela** e a reabre sozinho na próxima vez.
- A gravação é **segura**: o app escreve num arquivo temporário e só então
  troca o original — uma queda no meio do salvamento não corrompe o que você já
  tinha.
- Se o app fechar de forma inesperada com alterações não salvas, ele oferece
  **recuperá-las** ao abrir de novo (ver [Definições](definicoes.md#recuperacao-de-alteracoes)).

!!! warning "Não trabalhe numa tabela aberta de dentro de um .zip"
    Abrir a tabela direto de um `.zip` (ou de um anexo de e-mail) a coloca numa
    pasta **temporária**, que o Windows apaga. O HerbFlow avisa quando isso
    acontece e oferece **Salvar em outra pasta…**. Extraia o pacote para uma
    pasta sua antes de começar.
