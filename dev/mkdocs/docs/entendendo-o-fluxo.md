# Entendendo o fluxo

Olá! Se é sua primeira vez por aqui, esta página explica com calma o que é o
**herbflow**, o que tem dentro deste pacote e para onde o fluxo está indo — sem
pressa. Para já colocar a mão na massa, comece por
[1. Preparando a planilha](planilha/index.md).

## O que é o herbflow

O **herbflow** é o fluxo de coleta em si — registrar os metadados de cada
espécime, coletar as leituras espectrais no equipamento e transformar tudo num
artefato padronizado, pronto para arquivar e compartilhar. Ele não depende de
um formato único de ferramenta: é o mesmo fluxo, esteja ele numa planilha, num
app ou num equipamento integrado.

## As duas ferramentas deste pacote

Nesta primeira forma do fluxo, o herbflow reúne duas ferramentas usadas para
testar o caminho de coleta de ponta a ponta:

- **Planilha de coleta** (`herbflow_iHerbSpec.xlsm`) — usada durante a coleta
  em campo/bancada para registrar os metadados de cada leitura (espécime,
  sessão, instrumento, tipo de tecido, etc.).
- **Gerador de artefato** (`HerbFlow_iHerbSpec_Parser.exe`) — depois da coleta,
  junta a planilha preenchida com os arquivos de leitura do equipamento e produz
  o pacote final de dados, organizado e pronto para arquivar/compartilhar.

As duas ferramentas são **propositalmente independentes** — você roda a
planilha primeiro, depois roda o gerador de artefato manualmente, apontando-o
para os arquivos gerados durante a coleta. Não existe (ainda) comunicação
automática entre os dois; isso é intencional e faz parte do que este teste está
avaliando.

## O caminho, de ponta a ponta

![Fluxo: planilha, coleta em campo, pasta de leituras, gerador de artefato, duas pastas de saída](assets/diagrams/diagrama-fluxo.svg)

O caminho completo tem 3 etapas, sempre nesta ordem — e é exatamente essa a
sequência que o menu **Teste o fluxo**, à esquerda, segue:

1. **Preparando a planilha** — você abre `herbflow_iHerbSpec.xlsm`, configura
   a sessão e os espécimes, gera a tabela de coleta e define a pasta
   `readings/` ao lado da planilha. Ver
   [1. Preparando a planilha](planilha/index.md).
2. **Fazendo a coleta** — com a planilha como guia, você opera o equipamento
   espectral e salva cada leitura na pasta `readings/`. Ver
   [2. Fazendo a coleta](coleta/index.md).
3. **Gerando o artefato** — o gerador lê a planilha + a pasta de leituras e
   converte tudo, produzindo o artefato de saída: uma pasta com os dados
   **brutos** (arquivos originais, só renomeados) e outra com os dados
   **limpos** (leituras unificadas, prontas para análise), mais um relatório
   do que foi processado. Ver [3. Gerando o artefato](parser/index.md).

> As duas ferramentas nunca trocam dado diretamente — é sempre você quem leva
> a informação de uma pra outra (a planilha preenchida + a pasta de leituras).
> Isso é de propósito nesta fase de teste.

## O mesmo fluxo, vários formatos

A planilha + o gerador de artefato são a **primeira forma** do herbflow — a que
você testa hoje. O mesmo fluxo vai ganhar outros formatos:

- **App mobile** (em breve) — coleta em campo direto pelo celular.
- **Aplicação desktop** (em breve) — integrada ao equipamento InnoSpectra.

Todos levam ao **mesmo destino**: um artefato de protocolo padronizado,
compartilhável entre cientistas e herbários.

<figure markdown="span" class="hero-diagram">
  ![O mesmo fluxo herbflow em três formatos — planilha e parser (hoje), app mobile e aplicação desktop (em breve) — convergindo para um artefato de protocolo iHerbSpec, compartilhável entre cientistas e herbários](assets/diagrams/diagrama-herbflow-formatos.svg)
</figure>

## Protocolo de referência

Nesta fase de teste usamos o **iHerbSpec (v1.2.1)** como protocolo de
referência: é o que a planilha preenche e o que o artefato de saída segue hoje.
O toolkit foi pensado para se adaptar a outros protocolos (outros campos, outros
formatos de saída), o que será ampliado nos próximos testes.

!!! note "Isto é um teste de fluxo, não o produto final"
    O objetivo é testar com pessoas reais em campo se o caminho planilha →
    coleta → parser funciona bem na prática — qualquer dificuldade ou confusão
    que você encontrar é exatamente o tipo de feedback que este teste está
    procurando. O toolkit (e este guia) vai evoluir a partir do que testadores
    reais relatarem — **qualquer feedback seu é valioso** para o aprimoramento
    da ferramenta. Ver [Feedback](feedback.md).

## Por onde seguir

Agora que você já entende como o herbflow funciona, é hora de percorrer o
fluxo. Siga o menu **Teste o fluxo**, à esquerda, na ordem — começando por
**[1. Preparando a planilha](planilha/index.md)**.

!!! tip "Vale um primeiro teste em escala reduzida"
    Antes da sua coleta de verdade, considere percorrer o fluxo inteiro com
    poucos espécimes e poucas leituras. É o mesmo caminho, só menor — serve
    para ver as duas ferramentas conversando antes de você depender delas.
