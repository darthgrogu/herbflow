# O artefato de saída

Depois da conversão, o gerador produz o **artefato de saída** — o resultado
final de todo o fluxo, pronto para arquivar ou compartilhar.

## Duas coisas que não devem se confundir

- **Coleta** — o que você reuniu durante o processo de coleta: a planilha
  preenchida (metadados) + os arquivos de leitura que o equipamento gerou na
  pasta `readings/`. É informação **bruta**, cada arquivo ainda no formato e
  na convenção de nome do próprio equipamento — ver
  [Fazendo a coleta](../coleta/index.md).
- **Artefato final** — o resultado de rodar o [gerador de
  artefato](../parser/index.md) sobre essa coleta: os mesmos dados,
  reorganizados na gramática de um **protocolo** — hoje, o **iHerbSpec
  v1.2.1**. É essa saída reorganizada que representa o resultado "oficial"
  do fluxo — o que se arquiva, compartilha ou usa como referência.

!!! info "O protocolo é do artefato, não da coleta"
    A coleta em si não depende de protocolo nenhum — só de você conseguir
    fazer a [correspondência entre planilha e leituras](../coleta/correspondencia-arquivos.md).
    É só na conversão que os dados passam a seguir a gramática de um
    protocolo específico. Hoje esse protocolo é o iHerbSpec; o gerador foi
    pensado para se adaptar a outros no futuro (ver [Introdução](../index.md)).

## Estrutura de pastas

![Estrutura de pastas de entrada e dos dois artefatos de saída](../assets/diagrams/diagrama-saida.svg)

O gerador produz, dentro da pasta de saída escolhida, uma subpasta
(`iherbspec_dataset_output/`, ou o nome que você definir no campo "Nome do
artefato"), contendo:

- **`artefato_iherbspec_rawfiles/`** — pasta com os arquivos de leitura
  originais do equipamento, **sem nenhuma alteração de conteúdo**, só
  renomeados para seguir a convenção de nomes do protocolo. Serve como cópia
  de segurança fiel ao que o equipamento realmente gravou.
- **`artefato_iherbspec_cleaned/`** (opcional — só se "Gerar também o
  artefato limpo" estiver marcado) — pasta com uma leitura unificada por
  arquivo (comprimento de onda + absorbância/reflectância, sem o cabeçalho
  específico do fabricante do equipamento), mais uma única tabela de
  metadados (`metadata.xlsx`) cobrindo todas as sessões do lote. É a forma
  pronta para análise.
- **`RELATORIO.html`** (lote aceito) ou **`RELATORIO_REJEICAO.md`** (lote
  rejeitado) — soltos ao lado das pastas acima, nunca dentro delas. Ver
  [Relatório de sucesso](relatorio-sucesso.md) e
  [Relatório de rejeição](relatorio-rejeicao.md).

Os arquivos dentro das duas pastas são organizados por sessão. Diferente de
versões anteriores deste kit, **os artefatos não são mais `.zip`** — são
pastas simples, para você poder abrir e conferir o resultado direto, sem
precisar extrair nada toda vez.

!!! info "O formato de saída segue o protocolo de referência"
    Os nomes de arquivo e a estrutura do artefato seguem hoje o **iHerbSpec**,
    o protocolo de referência desta fase. É o parser que define esse formato —
    outros protocolos (com outros campos ou outra convenção de nomes) podem
    ser adaptados a ele, o que será ampliado nos próximos testes.

## Carregando o artefato para análise

Dois scripts prontos carregam o **artefato limpo**
(`artefato_iherbspec_cleaned/`) direto numa tabela única, pronta para
análise em Python ou R — sem precisar escrever o código de leitura você
mesmo. Funcionam com qualquer artefato limpo gerado pelo gerador de
artefato, não são específicos de um dataset.

O que os dois fazem, igual nos dois idiomas: leem o `metadata.xlsx`, e para
cada linha carregam o espectro correspondente em `sessions/<sessão>/`,
juntando tudo numa única tabela **longa** — uma linha por combinação de
(leitura, comprimento de onda), com todos os metadados da planilha
replicados. É o formato mais direto para começar uma análise (filtrar por
espécie, plotar por comprimento de onda, agrupar por `targetClass`, etc.).

!!! warning "Escopo: só importação, nada de análise"
    Estes scripts **só carregam os dados** — eles não fazem nenhuma análise
    discriminante, treinamento de modelo, nem nenhum tipo de machine
    learning. Também não normalizam os espectros numa matriz única nem
    interpolam os comprimentos de onda entre equipamentos diferentes (ver
    o aviso sobre nomes de coluna mais abaixo) — isso é processamento de
    dados de verdade, fora do escopo desta ferramenta.

    O herbflow é focado no **processo de coleta** — não na análise. Esse
    tipo de processamento mais pesado não deve rodar na máquina de coleta;
    para ter escala e inferências precisas num cenário real, ele vai
    precisar rodar nos servidores do herbário, não aqui.

### Python

Requer `pandas` e `openpyxl`:

```bash
pip install pandas openpyxl
```

[:octicons-download-24: Baixar carregar_artefato.py](../assets/scripts/carregar_artefato.py)

```python
from carregar_artefato import carregar_artefato_limpo

df = carregar_artefato_limpo("caminho/para/artefato_iherbspec_cleaned")
print(df.head())
```

Também roda direto da linha de comando:

```bash
python carregar_artefato.py caminho/para/artefato_iherbspec_cleaned
```

### R

Requer o pacote `readxl` (o resto usa só base R, de propósito — menos
dependência para instalar):

```r
install.packages("readxl")
```

[:octicons-download-24: Baixar carregar_artefato.R](../assets/scripts/carregar_artefato.R)

```r
source("carregar_artefato.R")

df <- carregar_artefato_limpo("caminho/para/artefato_iherbspec_cleaned")
head(df)
```

Também roda direto da linha de comando:

```bash
Rscript carregar_artefato.R caminho/para/artefato_iherbspec_cleaned
```

!!! warning "Nomes de coluna do espectro variam por equipamento"
    O InnoSpectra grava `Absorbance (AU)` / `Reflectance (unitless)`; o
    FieldSpec/ASD grava `Target Signal (raw)` / `Reflectance (%)` — os
    scripts **não** tentam unificar os dois formatos. Cada leitura carrega
    com as colunas que o arquivo realmente tem; a coluna `instrumentmodel`
    (da planilha) diz qual equipamento gerou cada linha, para você decidir
    como tratar isso na sua análise.
