# Glossário

Termos gerais usados ao longo deste guia. Para os campos específicos da
tabela de metadados (com descrição completa, status obrigatório/opcional
e protocolo de origem), veja o
[Dicionário de campos](aba-coleta/dicionario-de-campos.md) — esta página aqui
cobre o vocabulário do processo, não coluna por coluna.

**Aba Coleta**
: A parte do `HerbFlow.exe` onde você registra os metadados de cada
  espécime e monta a tabela de leituras. Ver [Aba Coleta](aba-coleta/index.md).

**Aba Conversão**
: A parte do `HerbFlow.exe` que junta a tabela da aba Coleta com as
  leituras do equipamento e produz o artefato final. Ver [Aba
  Conversão](aba-conversao/index.md).

**Artefato** (bruto / limpo)
: O resultado da conversão: duas pastas, uma com os arquivos de leitura
  originais renomeados (**bruto**) e outra com as leituras unificadas e
  prontas para análise (**limpo**). Ver [O artefato de
  saída](aba-conversao/artefato-de-saida.md).

**`filename_prefix`**
: Chave de busca interna que liga uma linha da tabela aos arquivos físicos
  de leitura. Não é o nome de arquivo final do protocolo. Ver [Dicionário
  de campos](aba-coleta/dicionario-de-campos.md).

**HerbFlow** (`HerbFlow.exe`)
: O aplicativo desktop que implementa o fluxo herbflow hoje — cobre coleta
  de metadados e conversão numa janela só, com duas abas.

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
  nomes de arquivo que a aba Coleta e a aba Conversão seguem hoje.

**Marcador do ponto de leitura** (`markerX`/`markerY`)
: Ponto marcado na foto do espécime, indicando onde uma leitura específica
  foi feita. Ver [Foto e marcação do ponto de
  leitura](aba-coleta/foto-e-marcacao.md).

**NIR**
: *Near-Infrared* (infravermelho próximo) — a faixa espectral que o
  equipamento mede.

**`readings/`**
: A pasta, ao lado da tabela exportada pela aba Coleta, onde ficam os
  arquivos gerados pelo equipamento durante a coleta. Ver [Preparando as
  leituras do equipamento](aba-conversao/preparando-leituras.md).

**`RELATORIO.html`**
: Relatório gerado quando um lote é aceito — inventário, flags, faixa
  espectral e gráficos de análise. Ver [O artefato de
  saída](aba-conversao/artefato-de-saida.md).

**`RELATORIO_REJEICAO.md`**
: Relatório gerado quando um lote é rejeitado — lista os motivos do
  bloqueio. Ver [O artefato de saída](aba-conversao/artefato-de-saida.md).

**Sessão** (`sessionId`)
: Um agrupamento de leituras feitas de uma vez (por exemplo, todas as
  leituras de um dia de coleta). Cada sessão tem um identificador único.

**`targetClass`**
: Classifica o que está sendo medido numa leitura — um tecido específico,
  um fundo, ou uma referência de calibração. Lista completa de códigos no
  [Dicionário de campos](aba-coleta/dicionario-de-campos.md).
