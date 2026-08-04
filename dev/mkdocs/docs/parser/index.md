# Gerando o artefato — visão geral

O gerador de artefato (`HerbFlow_iHerbSpec_Parser.exe`) é a ferramenta que
junta a planilha preenchida com a pasta `readings/` e produz o artefato final
de dados — organizado, com a nomenclatura do protocolo de referência (hoje o
**iHerbSpec**), e com um relatório detalhado do que foi processado.

> É aqui que o protocolo entra em cena. Hoje a conversão segue o iHerbSpec,
> mas é o parser que dá forma ao artefato — adaptá-lo a outros protocolos
> (outros campos, outra gramática de saída) é uma capacidade a ser ampliada
> nos próximos testes.

Ele roda como uma janela única, com **3 passos sequenciais** que precisam ser
conferidos antes de gerar.

Nesta seção:

- [Rodando o gerador](passo-a-passo.md) — os 3 passos da janela, um a um.
- [O artefato de saída](../saida/index.md) — o que o gerador produz: as duas
  pastas, e como carregar o resultado em Python ou R.
- [Relatório de sucesso](../saida/relatorio-sucesso.md) — o que o
  `RELATORIO.html` mostra quando o lote é aceito.
- [Relatório de rejeição](../saida/relatorio-rejeicao.md) — o que olhar
  quando o lote não é aceito.
