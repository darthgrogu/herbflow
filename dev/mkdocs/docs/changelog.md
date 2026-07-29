# Notas de versão

Registro de mudanças no **pacote de distribuição** (o que muda entre um
zip de release e o próximo) — não é o histórico de desenvolvimento de cada
ferramenta, que vive nos repositórios de origem (`herbflow-excel`,
`pytkinter_iherbspec_parser`), cada um com seu próprio changelog interno.

## v0.2-teste (2026-07-29)

- **Relatório de sucesso (`RELATORIO.html`) reorganizado**, com os gráficos
  exploratórios (visão geral, por espécie, curva de divergência, deriva
  temporal das referências) agora sempre presentes — antes eram um recurso
  oculto. Ganhou busca por espécie e exportação em PDF. Veja
  [Relatório de sucesso](saida/relatorio-sucesso.md).
- **Correção**: leituras sem identificação de espécie (`scientificName`
  vazio ou "indet.") não são mais agrupadas por engano como se fossem uma
  espécie — agora caem numa categoria própria, "Sem identificação de
  espécie".
- Gráficos que juntam todas as espécies (Visão geral, Médias) passam a
  agrupar por tipo de tecido em lotes com muitas espécies, evitando
  legendas ilegíveis; o agrupamento por equipamento agora distingue
  unidades físicas diferentes do mesmo modelo (modelo + nº de série).
- **Artefato de saída deixou de ser dois arquivos `.zip`** — agora são duas
  pastas simples (`raw/`, `clean/`), sem precisar extrair para conferir o
  resultado. Veja [Artefato de saída](saida/index.md).
- **Guia de uso passa a ser só a versão online** — o pacote não inclui mais
  uma cópia offline (ela ficava desatualizada rápido em relação à versão
  publicada); o pacote traz um atalho apontando para o guia online.

!!! note "Primeira versão de teste"
    A v0.1 foi a primeira versão de teste do pacote — não há uma release
    anterior a ela para comparar, então o registro desta página começa
    a partir da v0.2.
