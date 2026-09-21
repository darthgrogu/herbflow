# O artefato de saída

Depois da conversão, a aba Conversão produz o **artefato de saída** — o
resultado final de todo o fluxo, pronto para arquivar ou compartilhar.

## Duas coisas que não devem se confundir

- **Coleta** — o que você reuniu na aba Coleta + os arquivos de leitura que
  o equipamento gerou na pasta `readings/`. É informação **bruta**, cada
  arquivo ainda no formato e na convenção de nome do próprio equipamento —
  ver [Preparando as leituras do equipamento](preparando-leituras.md).
- **Artefato final** — o resultado de rodar a conversão sobre essa coleta:
  os mesmos dados, reorganizados na gramática de um **protocolo** — hoje, o
  **iHerbSpec v1.2.1**. É essa saída reorganizada que representa o resultado
  "oficial" do fluxo — o que se arquiva, compartilha ou usa como referência.

!!! info "O protocolo é do artefato, não da coleta"
    A coleta em si não depende de protocolo nenhum. É só na conversão que os
    dados passam a seguir a gramática de um protocolo específico. Hoje esse
    protocolo é o iHerbSpec; a aba Conversão foi pensada para se adaptar a
    outros no futuro (ver [Introdução](../index.md)).

## Estrutura de pastas

![Estrutura de pastas de entrada e dos dois artefatos de saída](../assets/diagrams/diagrama-saida.svg)

A conversão produz, dentro da pasta de saída escolhida, uma subpasta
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
  [Relatório de sucesso](#relatorio-de-sucesso-relatoriohtml) e [Relatório
  de rejeição](#relatorio-de-rejeicao-relatorio_rejeicaomd) abaixo.

Os arquivos dentro das duas pastas são organizados por sessão. Diferente de
versões anteriores deste kit, **os artefatos não são mais `.zip`** — são
pastas simples, para você poder abrir e conferir o resultado direto, sem
precisar extrair nada toda vez.

!!! info "O formato de saída segue o protocolo de referência"
    Os nomes de arquivo e a estrutura do artefato seguem hoje o **iHerbSpec**,
    o protocolo de referência desta fase. É a aba Conversão que define esse
    formato — outros protocolos (com outros campos ou outra convenção de
    nomes) podem ser adaptados a ele, o que será ampliado nos próximos testes.

## Relatório de sucesso (`RELATORIO.html`)

Quando o lote é **aceito**, a conversão escreve um único `RELATORIO.html`,
ao lado das duas pastas de artefato — um documento autocontido (abre direto
no navegador, sem precisar de internet), organizado em **3 páginas**:

1. **Sobre este artefato** — a página inicial. Explica o que cada parte do
   artefato significa (não muda entre rodadas) e traz dois cartões que já
   levam direto para as outras duas páginas.
2. **Log de conversão** — o que aconteceu durante o processo: inventário
   ("Resumo"), qualquer ocorrência que vale atenção ("Avisos e Erros") e a
   tabela "Equipamento e faixa espectral". Existe **sempre**, mesmo num lote
   só bruto (sem artefato limpo).
3. **Relatório Espectral** — os gráficos de exploração dos dados. Só existe
   quando há artefato **limpo** no lote — se não houver, essa página nem
   aparece.

Um **seletor de idioma** (Português / English / Español) no topo troca o
texto da interface em tempo real, sem recarregar a página.

!!! warning "Traduções em rascunho"
    O português é a versão de referência. As versões em inglês e espanhol
    ainda são um rascunho, ainda não revisado.

### "Log de conversão" — o que aconteceu no processo

- **Resumo** — quantas leituras, quantas sessões, faixa espectral coberta.
- **Avisos e Erros** — qualquer ocorrência que não impediu a geração mas
  vale a atenção (ex.: leitura sem arquivo de reflectância, aviso de
  configuração regional do Windows afetando números decimais).
- **Equipamento e faixa espectral** — uma tabela com a faixa de comprimento
  de onda, passo e número de pontos por modelo de equipamento presente no
  lote (útil principalmente quando o lote mistura mais de um equipamento).

### "Relatório Espectral" — os dados do lote, em gráfico

Visão geral de todas as leituras, por espécie, por espécime, e uma curva de
divergência entre espécies. Duas abas permitem alternar entre absorbância e
reflectância.

!!! info "Os gráficos vêm só do artefato limpo"
    Se você desmarcou "Gerar também o artefato limpo" no passo 3, o lote
    ainda é aceito e o `RELATORIO.html` ainda sai, só que **sem a página
    Relatório Espectral** (não há dado espectral processado para plotar).

**Esta página pode ser baixada em PDF** — um botão fixo "Exportar PDF" (usa
a função de impressão do próprio navegador, sem precisar de nenhum programa
extra) gera um PDF só com o conteúdo dela, pronto para compartilhar.

!!! warning "Lote com mais de um equipamento"
    A tabela "Equipamento e faixa espectral" funciona bem com qualquer
    combinação, e as duas pastas de artefato saem corretas para todos os
    equipamentos. Mas os **gráficos do Relatório Espectral** hoje só mostram
    leituras do InnoSpectra — o FieldSpec/ASD usa nomes de coluna diferentes
    internamente, então essas leituras não aparecem nos gráficos, mesmo
    tendo dado espectral real.

## Relatório de rejeição (`RELATORIO_REJEICAO.md`)

Quando o lote **não é aceito**, a conversão escreve `RELATORIO_REJEICAO.md`
na pasta de saída, em vez de qualquer pasta de artefato.

!!! note "Ainda é texto simples (Markdown), não HTML"
    Diferente do relatório de sucesso, o relatório de rejeição ainda é um
    arquivo `.md` simples — sem menu, sem gráficos, sem seletor de idioma. É
    só texto, mas abre em qualquer editor e já traz o essencial: por que o
    lote foi rejeitado.

O relatório lista exatamente os motivos do bloqueio — por exemplo:

- Linha da tabela inválida (campo obrigatório vazio, chave de busca
  duplicada).
- Arquivo de leitura faltando para alguma linha.
- Arquivo encontrado, mas não reconhecido/não conseguiu ser lido.

A regra é rígida aqui: **qualquer um** desses motivos, mesmo numa única
linha, rejeita o lote inteiro — não é aceito "gerar o que der certo e
avisar sobre o resto". Corrija o que o relatório apontar e rode de novo.

## Carregando o artefato para análise

Dois scripts prontos carregam o **artefato limpo**
(`artefato_iherbspec_cleaned/`) direto numa tabela única, pronta para
análise em Python ou R — sem precisar escrever o código de leitura você
mesmo. Funcionam com qualquer artefato limpo, não são específicos de um
dataset.

O que os dois fazem, igual nos dois idiomas: leem o `metadata.xlsx`, e para
cada linha carregam o espectro correspondente em `sessions/<sessão>/`,
juntando tudo numa única tabela **longa** — uma linha por combinação de
(leitura, comprimento de onda), com todos os metadados replicados. É o
formato mais direto para começar uma análise (filtrar por espécie, plotar
por comprimento de onda, agrupar por `targetClass`, etc.).

!!! warning "Escopo: só importação, nada de análise"
    Estes scripts **só carregam os dados** — eles não fazem nenhuma análise
    discriminante, treinamento de modelo, nem nenhum tipo de machine
    learning. Também não normalizam os espectros numa matriz única nem
    interpolam os comprimentos de onda entre equipamentos diferentes (ver o
    aviso sobre nomes de coluna mais abaixo) — isso é processamento de dados
    de verdade, fora do escopo desta ferramenta.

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
    (da tabela) diz qual equipamento gerou cada linha, para você decidir
    como tratar isso na sua análise.
