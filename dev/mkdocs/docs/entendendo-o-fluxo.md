# Entendendo o fluxo

Olá! Se é sua primeira vez por aqui, esta página explica com calma o que é o
**HerbFlow**, o que tem dentro deste pacote e para onde o projeto está indo
— sem pressa. Para já colocar a mão na massa, comece pelo [Guia
rápido](guia-rapido.md).

## O que é o herbflow

O **herbflow** é o fluxo de coleta em si — registrar os metadados de cada
espécime, coletar as leituras espectrais no equipamento e transformar tudo
num artefato padronizado, pronto para arquivar e compartilhar. Ele não
depende de um formato único de ferramenta: é o mesmo fluxo, esteja ele num
app desktop, num app mobile ou num equipamento integrado.

## Um único app, uma janela de trabalho

**HerbFlow** é o aplicativo desktop (`HerbFlow.exe`) que implementa esse
fluxo hoje. O trabalho acontece na **Coleta**: você registra os metadados de
cada espécime (sessão, instrumento, tecido, e opcionalmente uma foto com o
ponto de leitura marcado), monta a tabela de leituras esperadas e acompanha,
ao vivo, os arquivos que o equipamento vai gravando na pasta de trabalho.
Quando está tudo certo, o botão **Exportar…** confere o conjunto e gera o
resultado final.

!!! info "Não é mais duas ferramentas separadas"
    Até a v0.2, a coleta de metadados era feita numa planilha Excel à parte, e
    só a conversão rodava neste app. A partir da v0.3, tudo vive no mesmo
    aplicativo — sem planilha separada, sem exportar e reimportar nada à mão. E
    a antiga aba **Conversão** deixou de existir: exportar é agora uma **ação**
    da Coleta, não uma etapa à parte.

## O caminho, de ponta a ponta

![Fluxo: Coleta, leituras no equipamento, pasta readings/, Exportar, duas pastas de saída](assets/diagrams/diagrama-fluxo.svg)

O caminho completo tem 3 momentos, sempre nesta ordem — e é exatamente esse o
caminho que o [Guia rápido](guia-rapido.md) percorre com você, na prática:

1. **Coleta** — você configura a sessão, cadastra os espécimes, gera a tabela
   de leituras esperadas e a **salva** numa pasta sua. Essa pasta passa a ser a
   **pasta de trabalho**. Ver [Coleta](coleta/index.md).
2. **Leituras no equipamento** — com a tabela como guia, você opera o
   equipamento espectral e salva cada leitura na subpasta `readings/` da pasta
   de trabalho. O app confere os arquivos **enquanto você coleta** e mostra o que
   já tem leitura e o que falta. Ver [Pasta de trabalho e
   leituras](coleta/pasta-de-trabalho.md).
3. **Exportar…** — a janela confere a tabela e a pasta de leituras e produz o
   artefato de saída: uma pasta com os dados **brutos** (arquivos originais,
   só renomeados) e outra com os dados **limpos** (leituras unificadas, prontas
   para análise), mais um relatório do que foi processado. Ver
   [Exportar](exportar/index.md).

## O mesmo fluxo, vários formatos

O HerbFlow é a **primeira forma** completa desse fluxo — a que você testa
hoje. O mesmo fluxo vai ganhar outros formatos:

- **App mobile** (em breve) — coleta em campo direto pelo celular, usando o
  mesmo conceito de foto + marcação do ponto de leitura.

Todos levam ao **mesmo destino**: um artefato de protocolo padronizado,
compartilhável entre cientistas e herbários.

<figure markdown="span" class="hero-diagram">
  ![O HerbFlow, aplicativo desktop de hoje, e um futuro app mobile convergindo para um artefato de protocolo iHerbSpec, compartilhável entre cientistas e herbários](assets/diagrams/diagrama-herbflow-formatos.svg)
</figure>

## Protocolo de referência

Nesta fase de teste usamos o **iHerbSpec (v1.2.1)** como protocolo de
referência: é o que a Coleta preenche e o que o artefato de saída segue hoje. O
protocolo só é **aplicado na exportação** — na coleta você trabalha com os
campos do HerbFlow. O objetivo de longo prazo é um HerbFlow **multi-protocolo**
— personalizar campos e adicionar outros protocolos além do iHerbSpec — mas isso
ainda não existe nesta versão (ver [Dicionário de
campos](coleta/dicionario-de-campos.md)).

!!! note "Isto é um teste de fluxo, não o produto final"
    O objetivo é testar com pessoas reais em campo se o caminho coleta →
    exportação funciona bem na prática — qualquer dificuldade ou confusão que
    você encontrar é exatamente o tipo de feedback que este teste está
    procurando. O toolkit (e este guia) vai evoluir a partir do que testadores
    reais relatarem — **qualquer feedback seu é valioso** para o aprimoramento
    da ferramenta. Ver [Feedback](feedback.md).

## Por onde seguir

- Ainda não testou? Vá para o **[Guia rápido](guia-rapido.md)** — um
  passo a passo curto, em formato de checklist.
- Quer o detalhe de alguma parte? Veja **[Coleta](coleta/index.md)** (a janela
  principal) ou **[Exportar](exportar/index.md)** (a geração do resultado).
