# Glossário

Termos gerais usados ao longo deste guia. Para os campos específicos da
tabela de metadados (com descrição completa, regra de preenchimento e
protocolo de origem), veja o
[Dicionário de campos](coleta/dicionario-de-campos.md) — esta página aqui
cobre o vocabulário do processo, não coluna por coluna.

**Alvo** (marcador anotado)
: Anel com uma janela transparente no centro, desenhado na **cópia anotada**
  da foto na exportação. O centro da janela é o ponto da leitura; o anel
  carrega um código (classe, face, índice) legível por máquina. Ver [Imagens
  anotadas e leitura por máquina](coleta/imagens-anotadas.md).

**Artefato** (bruto / limpo)
: O resultado da exportação: duas pastas, uma com os arquivos de leitura
  originais renomeados (**bruto**) e outra com as leituras unificadas e
  prontas para análise (**limpo**). Ver [O artefato de
  saída](exportar/artefato-de-saida.md).

**Coleta**
: A janela principal do `HerbFlow.exe`, onde você registra os metadados de
  cada espécime, monta a tabela de leituras e acompanha os arquivos do
  equipamento. Ver [Coleta](coleta/index.md).

**Cópia de recuperação**
: Cópia separada das alterações ainda não salvas, guardada pelo app a cada
  minuto para o caso de ele fechar de forma inesperada. Não toca na sua
  tabela. Ver [Definições](coleta/definicoes.md#recuperacao-de-alteracoes).

**Exportar…**
: O botão da Coleta que abre a janela de exportação: confere a tabela e as
  leituras e gera o artefato. Substituiu a antiga aba **Conversão**. Ver
  [Exportar](exportar/index.md).

**`filename_prefix`**
: Chave de busca interna que liga uma linha da tabela aos arquivos físicos
  de leitura. Não é o nome de arquivo final do protocolo. Ver [Pasta de
  trabalho e leituras](coleta/pasta-de-trabalho.md).

**`folderpath`**
: Coluna do `metadata.xlsx` (só na exportação por taxonomia) que diz a pasta
  de cada leitura dentro do artefato. Ver [O artefato de
  saída](exportar/artefato-de-saida.md#como-as-leituras-sao-organizadas).

**HerbFlow** (`HerbFlow.exe`)
: O aplicativo desktop que implementa o fluxo herbflow hoje — cobre a coleta
  de metadados, o acompanhamento das leituras e a exportação numa janela só.

**herbflow**
: Nome do fluxo/produto: o processo completo de coleta de metadados
  espectrais de espécimes de herbário, do qual o iHerbSpec é um dos
  protocolos possíveis (não o único).

**herbflow NIR Collection Kit**
: O nome deste **pacote de distribuição/teste** específico — o aplicativo
  HerbFlow, testado com equipamentos NIR nesta fase. É um nome de pacote,
  não do fluxo: o **herbflow** em si não é limitado à faixa espectral NIR.

**iHerbSpec**
: O protocolo de metadados usado por este teste (versão **v1.2.1**) —
  define os nomes de campo, os códigos de classificação e a gramática de
  nomes de arquivo que a Coleta e a exportação seguem hoje.

**Lista para o equipamento** (`<tabela>_equipment.csv`)
: Arquivo opcional gravado ao lado da tabela, com a coluna `Sample ID` igual ao
  `filename_prefix` de cada linha, para carregar no software do equipamento.
  Ver [Definições](coleta/definicoes.md).

**Marcador do ponto de leitura** (`markerX`/`markerY`)
: Ponto marcado na foto do espécime, indicando onde uma leitura específica
  foi feita. Ver [Fotos e marcadores](coleta/fotos-e-marcadores.md).

**NIR**
: *Near-Infrared* (infravermelho próximo) — a faixa espectral que o
  equipamento mede.

**Pasta de trabalho**
: A pasta onde a tabela é salva. Dentro dela ficam `readings/` (leituras do
  equipamento) e `photos/` (fotos); o app confere essas duas pastas enquanto
  você coleta. Ver [Pasta de trabalho e leituras](coleta/pasta-de-trabalho.md).

**`readings/`**
: A subpasta da pasta de trabalho onde ficam os arquivos gerados pelo
  equipamento durante a coleta.

**`RELATORIO.html`**
: Relatório gerado quando um lote é aceito — resumo, avisos, faixa
  espectral e gráficos de análise. Ver [O artefato de
  saída](exportar/artefato-de-saida.md).

**`RELATORIO_REJEICAO.md`**
: Relatório gerado quando um lote é rejeitado — lista os motivos do
  bloqueio. Ver [O artefato de saída](exportar/artefato-de-saida.md).

**Sessão** (`sessionId`)
: Um agrupamento de leituras feitas de uma vez (por exemplo, todas as
  leituras de um dia de coleta). Cada sessão tem um identificador único.

**`targetClass`**
: Classifica o que está sendo medido numa leitura — um tecido específico,
  um fundo, ou uma referência de calibração. Lista completa de códigos no
  [Dicionário de campos](coleta/dicionario-de-campos.md).

**Validação** (erro / aviso)
: A conferência que o grid faz enquanto você trabalha: **erro** (vermelho) é o
  que impediria a exportação; **aviso** (âmbar) é só um alerta. Ver [Grid,
  validação e lote](coleta/grid-e-lote.md).
