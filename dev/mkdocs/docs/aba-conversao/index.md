# Aba Conversão — visão geral

A aba **Conversão** junta a tabela exportada pela [aba
Coleta](../aba-coleta/index.md) — ou uma planilha de metadados existente,
no formato antigo — com os arquivos de leitura do equipamento, e produz o
artefato final: organizado, com a nomenclatura do protocolo de referência
(hoje, o **iHerbSpec**), e com um relatório detalhado do que foi
processado.

!!! info "O protocolo é do artefato, não da coleta"
    A coleta em si não depende de protocolo nenhum — só de você conseguir
    fazer a correspondência entre a tabela e as leituras (ver [Preparando as
    leituras do equipamento](preparando-leituras.md)). É só na conversão que
    os dados passam a seguir a gramática de um protocolo específico. Hoje
    esse protocolo é o iHerbSpec; a aba Conversão foi pensada para se
    adaptar a outros no futuro (ver [Dicionário de
    campos](../aba-coleta/dicionario-de-campos.md)).

Ela funciona com **3 passos sequenciais**, dentro da mesma janela do app.

Nesta seção:

- [Preparando as leituras do equipamento](preparando-leituras.md) — a pasta
  `readings/`, e como o nome dos arquivos precisa corresponder à tabela.
- [Rodando o gerador](rodando-o-gerador.md) — os 3 passos da aba, um a um.
- [O artefato de saída](artefato-de-saida.md) — o que a conversão produz:
  as duas pastas, os relatórios, e como carregar o resultado em Python ou R.
