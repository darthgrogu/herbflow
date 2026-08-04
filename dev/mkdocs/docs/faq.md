# Perguntas frequentes

Respostas rápidas para dúvidas comuns — cada uma linka para a seção
completa se você quiser mais detalhe.

**Preciso de internet para usar o kit?**
: Para as ferramentas, não: a planilha e o gerador de artefato rodam 100%
  offline depois de baixados. Só este guia é online — ele fica em constante
  atualização, então o pacote traz um atalho para a versão publicada em vez
  de uma cópia que envelheceria dentro do zip.

**Como faço um primeiro teste antes de coletar pra valer?**
: Percorra o mesmo fluxo em escala reduzida — uma sessão curta, dois ou três
  espécimes, poucas leituras. Serve para ver as duas ferramentas conversando
  antes de você depender delas. Siga o menu **Teste o fluxo**, começando por
  [1. Preparando a planilha](planilha/index.md).

**Abri o `.xlsm` e não aparece o menu iHerbSpec no Excel. O que eu faço?**
: O caso mais comum é o arquivo ainda estar bloqueado pelo Windows (por ter
  vindo da internet) — o Excel carrega, mas as macros não rodam sem o passo
  de desbloqueio manual. Ver
  [Requisitos e desbloqueio](planilha/requisitos-desbloqueio.md).

**Por que o gerador produz duas pastas em vez de uma só?**
: Uma é o **bruto** (arquivos originais do equipamento, só renomeados —
  cópia de segurança fiel) e outra é o **limpo** (leituras unificadas,
  prontas para análise). Ver [O artefato de saída](saida/index.md).

**O lote foi rejeitado. E agora?**
: Abra o `RELATORIO_REJEICAO.md` na pasta de saída — ele lista exatamente
  os motivos do bloqueio, linha por linha. Corrija e rode de novo. Ver
  [Relatório de rejeição](saida/relatorio-rejeicao.md).

**Posso misturar leituras de InnoSpectra e FieldSpec no mesmo lote?**
: Sim, o gerador aceita — as duas pastas de artefato saem corretas para os
  dois equipamentos. Mas os gráficos do relatório hoje só mostram as leituras
  do InnoSpectra: o FieldSpec/ASD usa nomes de coluna diferentes
  internamente. Ver
  [Relatório de sucesso](saida/relatorio-sucesso.md).

**Encontrei um problema. Onde reporto?**
: Ver [Problemas conhecidos / feedback](feedback.md).
