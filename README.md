# herbflow

O **herbflow** é um fluxo de coleta de dados de espécimes de herbário. O
**HerbFlow** (`HerbFlow.exe`) é o aplicativo desktop desse fluxo: você
registra a sessão, o instrumento e os espécimes na **Coleta**, acompanha as
leituras que o equipamento grava na pasta de trabalho e, com o botão
**Exportar…**, gera um artefato organizado no formato **iHerbSpec (v1.2.1)**,
pronto para arquivar e compartilhar.

![Coleta e leituras do equipamento, mais a exportação no formato iHerbSpec, resultam no artefato de saída](dev/mkdocs/docs/assets/diagrams/diagrama-equacao.svg)

Esta é uma versão de **teste de fluxo**: o objetivo é validar com pessoas
reais, em herbário, se o caminho da coleta à exportação funciona bem na
prática — não entregar um produto final. Hoje o foco é a coleta espectral
(NIR), no Windows.

## 📖 Guia

O **[guia online](https://darthgrogu.github.io/herbflow/)** traz a página de
download e um guia rápido para a primeira coleta. É sempre a versão mais
atual; o pacote não inclui cópia offline.

## ⬇️ Baixe o pacote de teste

**Não é necessário clonar ou baixar o código deste repositório.**

**[⬇️ Baixar herbflow-desktop-v0.3.0.zip](../../releases/download/v0.3.0/herbflow-desktop-v0.3.0.zip)**
(ou veja todas as versões na aba [Releases](../../releases))

O pacote traz só o aplicativo (`HerbFlow.exe`) — nenhuma instalação de
Python ou de outra ferramenta é necessária. O **?** no rodapé do app abre o
guia online.

## Algo deu errado no seu teste?

Anote o que você tentava fazer, o que apareceu na tela e, se possível, o
relatório que a exportação produz (`RELATORIO.html` ou
`RELATORIO_REJEICAO.md`, dentro da pasta de saída). Mande para quem te
enviou o pacote, ou abra uma [Issue](../../issues) neste repositório.

## Licença

O código deste repositório (script de empacotamento e guia) é distribuído
sob a licença MIT — veja [`LICENSE`](LICENSE). O aplicativo (`HerbFlow.exe`)
vem de um projeto separado, com seu próprio histórico e decisões de
licenciamento.
