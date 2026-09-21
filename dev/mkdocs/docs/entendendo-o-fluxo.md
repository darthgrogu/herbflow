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

## Um único app, duas abas

**HerbFlow** é o aplicativo desktop (`HerbFlow.exe`) que implementa esse
fluxo hoje. Ele tem duas abas:

- **Coleta** — onde você registra os metadados de cada espécime (sessão,
  instrumento, tecido, e opcionalmente uma foto com o ponto de leitura
  marcado) e monta a tabela de leituras esperadas.
- **Conversão** — depois da coleta com o equipamento, junta essa tabela com
  os arquivos de leitura e produz o artefato final de dados, organizado e
  pronto para arquivar/compartilhar.

!!! info "Não é mais duas ferramentas separadas"
    Até a v0.2, a coleta de metadados era feita numa planilha Excel à parte,
    e só a conversão rodava neste app. A partir da v0.3, as duas etapas
    vivem no mesmo aplicativo — sem planilha separada, sem exportar e
    reimportar nada à mão entre uma etapa e outra.

## O caminho, de ponta a ponta

![Fluxo: aba Coleta, leituras no equipamento, pasta de leituras, aba Conversão, duas pastas de saída](assets/diagrams/diagrama-fluxo.svg)

O caminho completo tem 3 etapas, sempre nesta ordem — e é exatamente esse o
caminho que o [Guia rápido](guia-rapido.md) percorre com você, na prática:

1. **Aba Coleta** — você configura a sessão, cadastra os espécimes, gera a
   tabela de leituras esperadas e define a pasta `readings/` ao lado da
   tabela exportada. Ver [Aba Coleta](aba-coleta/index.md).
2. **Leituras no equipamento** — com a tabela como guia, você opera o
   equipamento espectral e salva cada leitura na pasta `readings/`. Ver
   [Preparando as leituras do equipamento](aba-conversao/preparando-leituras.md).
3. **Aba Conversão** — lê a tabela + a pasta de leituras e converte tudo,
   produzindo o artefato de saída: uma pasta com os dados **brutos**
   (arquivos originais, só renomeados) e outra com os dados **limpos**
   (leituras unificadas, prontas para análise), mais um relatório do que foi
   processado. Ver [Aba Conversão](aba-conversao/index.md).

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
referência: é o que a aba Coleta preenche e o que o artefato de saída segue
hoje. O objetivo de longo prazo é um HerbFlow **multi-protocolo** —
personalizar campos e adicionar outros protocolos além do iHerbSpec — mas
isso ainda não existe nesta versão (ver [Dicionário de
campos](aba-coleta/dicionario-de-campos.md)).

!!! note "Isto é um teste de fluxo, não o produto final"
    O objetivo é testar com pessoas reais em campo se o caminho coleta →
    conversão funciona bem na prática — qualquer dificuldade ou confusão
    que você encontrar é exatamente o tipo de feedback que este teste está
    procurando. O toolkit (e este guia) vai evoluir a partir do que
    testadores reais relatarem — **qualquer feedback seu é valioso** para o
    aprimoramento da ferramenta. Ver [Feedback](feedback.md).

## Por onde seguir

- Ainda não testou? Vá para o **[Guia rápido](guia-rapido.md)** — um
  passo a passo curto, em formato de checklist.
- Quer o detalhe de uma aba específica? Veja **[Aba
  Coleta](aba-coleta/index.md)** ou **[Aba
  Conversão](aba-conversao/index.md)**.
