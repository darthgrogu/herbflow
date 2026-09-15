# herbflow NIR Collection Kit

O **herbflow** é um aplicativo desktop único (`HerbFlow_iHerbSpec_Parser.exe`)
para testar o fluxo de coleta de dados espectrais (NIR) de espécimes de
herbário: uma aba **Coleta** para registrar os metadados da amostra e uma aba
**Conversão** que junta esses metadados com as leituras do equipamento,
produzindo um pacote de dados organizado e pronto para arquivar/compartilhar.
A partir da v0.3, as duas etapas vivem no mesmo app — não é mais necessário
preencher uma planilha Excel separada.

![Coleta e leituras do equipamento, mais a conversão com o protocolo iHerbSpec, resulta no artefato de saída](dev/mkdocs/docs/assets/diagrams/diagrama-equacao.svg)

O herbflow não depende de um protocolo específico — nesta fase de teste
usamos o **iHerbSpec (v1.2.1)** como protocolo de referência. Esta é uma
versão de **teste de fluxo**: o objetivo é validar com pessoas reais em campo
se o caminho coleta → conversão funciona bem na prática, não entregar um
produto final.

## 📖 Guia de uso completo

O passo a passo detalhado (requisitos, a coleta, a conversão, o artefato de
saída) está no **[guia de uso online](https://darthgrogu.github.io/herbflow-nir-collection-kit/)**
— é a versão sempre mais atual; o pacote de teste não inclui uma cópia offline.

## ⬇️ Baixe o pacote de teste

**Não é necessário clonar ou baixar o código deste repositório.**

**[⬇️ Baixar herbflow-nir-collection-kit-v0.3.0.zip](../../releases/download/v0.3.0/herbflow-nir-collection-kit-v0.3.0.zip)**
(ou veja todas as versões na aba [Releases](../../releases))

O pacote traz só o aplicativo (`HerbFlow_iHerbSpec_Parser.exe`) — nenhuma
planilha, nenhuma instalação de Python necessária. O guia de uso é só online
(link acima) — o pacote traz apenas um atalho pra ele.

## Algo deu errado no seu teste?

Anote o que você tentava fazer, o que apareceu na tela, e — se possível — o
arquivo de relatório que o gerador produz (`RELATORIO.html` ou
`RELATORIO_REJEICAO.md`, dentro da pasta de saída). Mande para quem te
enviou o pacote, ou abra uma [Issue](../../issues) neste repositório.

## Licença

O código deste repositório (scripts de empacotamento e documentação) é
distribuído sob a licença MIT — veja [`LICENSE`](LICENSE). O aplicativo
(`HerbFlow_iHerbSpec_Parser.exe`) vem de um projeto separado, com seu próprio
histórico e decisões de licenciamento.
