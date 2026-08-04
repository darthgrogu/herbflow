# herbflow NIR Collection Kit

O **herbflow** reúne duas ferramentas para testar o fluxo de coleta de dados
espectrais (NIR) de espécimes de herbário: uma **planilha** para registrar os
metadados da coleta (`herbflow_iHerbSpec.xlsm`) e um **gerador de artefato**
que junta a planilha preenchida com as leituras do equipamento
(`HerbFlow_iHerbSpec_Parser.exe`), produzindo um pacote de dados organizado e pronto
para arquivar/compartilhar.

![Planilha e leituras do equipamento, mais o gerador de artefato com o protocolo iHerbSpec, resulta no artefato de saída](dev/mkdocs/docs/assets/diagrams/diagrama-equacao.svg)

O herbflow não depende de um protocolo específico — nesta fase de teste
usamos o **iHerbSpec (v1.2.1)** como protocolo de referência. Esta é uma
versão de **teste de fluxo**: o objetivo é validar com pessoas reais em campo
se o caminho planilha → coleta → parser funciona bem na prática, não entregar
um produto final.

## 📖 Guia de uso completo

O passo a passo detalhado (requisitos, desbloqueio do `.xlsm`, a coleta, o
parser, o artefato de saída) está no **[guia de uso online](https://darthgrogu.github.io/herbflow-nir-collection-kit/)**
— é a versão sempre mais atual; o pacote de teste não inclui uma cópia offline.

## ⬇️ Baixe o pacote de teste

**Não é necessário clonar ou baixar o código deste repositório.**

**[⬇️ Baixar herbflow-nir-collection-kit-v0.2.0.zip](../../releases/download/v0.2.0/herbflow-nir-collection-kit-v0.2.0.zip)**
(ou veja todas as versões na aba [Releases](../../releases))

O pacote traz as duas ferramentas do fluxo: a planilha de metadados
(`herbflow_iHerbSpec.xlsm`) e o gerador de artefato
(`HerbFlow_iHerbSpec_Parser.exe`). O guia de uso é só online (link acima) —
o pacote traz apenas um atalho pra ele.

## Algo deu errado no seu teste?

Anote o que você tentava fazer, o que apareceu na tela, e — se possível — o
arquivo de relatório que o gerador produz (`RELATORIO.html` ou
`RELATORIO_REJEICAO.md`, dentro da pasta de saída). Mande para quem te
enviou o pacote, ou abra uma [Issue](../../issues) neste repositório.

## Licença

O código deste repositório (scripts de empacotamento e documentação) é
distribuído sob a licença MIT — veja [`LICENSE`](LICENSE). A planilha e o
gerador de artefato vêm de dois projetos separados, com seu próprio
histórico e decisões de licenciamento.
