# Perguntas frequentes

Respostas rápidas para dúvidas comuns — cada uma linka para a seção
completa se você quiser mais detalhe.

**O Windows bloqueou a abertura do `HerbFlow.exe`. É vírus?**
: Não — é a falta de assinatura digital de código, um certificado pago que o
  projeto ainda não usa nesta fase de teste. O Windows está dizendo que não
  reconhece quem publicou o programa, não que encontrou algo malicioso. Siga
  em **Mais informações → Executar assim mesmo**, e veja o cuidado que vale
  ter em [Baixe o pacote](baixe-o-pacote.md#o-windows-vai-avisar-que-nao-conhece-este-programa).

**Preciso de internet para usar o HerbFlow?**
: Não: o app roda 100% offline depois de baixado. Só este guia é online —
  ele fica em constante atualização, então o pacote traz um atalho para a
  versão publicada em vez de uma cópia que envelheceria dentro do zip.

**Posso testar sem estar com o equipamento espectral?**
: Sim — a fase de **Coleta** inteira (sessão, espécimes, foto e marcação,
  geração e exportação da tabela) funciona sem nenhuma leitura. Só a
  **Conversão** precisa de arquivos do equipamento. Ver
  [Guia rápido](guia-rapido.md).

**Como faço um primeiro teste antes de coletar pra valer?**
: Siga o [Guia rápido](guia-rapido.md) — uma sessão curta, um ou dois
  espécimes, poucas leituras. Serve para ver a aba Coleta e a aba Conversão
  conversando antes de você depender delas numa coleta de verdade.

**Preciso de Excel para usar o HerbFlow?**
: Não. A partir da v0.3, não existe mais planilha Excel — a coleta de
  metadados acontece direto na aba Coleta do próprio `HerbFlow.exe`.

**Por que a conversão produz duas pastas em vez de uma só?**
: Uma é o **bruto** (arquivos originais do equipamento, só renomeados —
  cópia de segurança fiel) e outra é o **limpo** (leituras unificadas,
  prontas para análise). Ver [O artefato de saída](aba-conversao/artefato-de-saida.md).

**O lote foi rejeitado. E agora?**
: Abra o `RELATORIO_REJEICAO.md` na pasta de saída — ele lista exatamente
  os motivos do bloqueio, linha por linha. Corrija e rode de novo. Ver
  [O artefato de saída](aba-conversao/artefato-de-saida.md).

**Posso misturar leituras de InnoSpectra e FieldSpec no mesmo lote?**
: Sim, a conversão aceita — as duas pastas de artefato saem corretas para os
  dois equipamentos. Mas os gráficos do relatório hoje só mostram as leituras
  do InnoSpectra: o FieldSpec/ASD usa nomes de coluna diferentes
  internamente. Ver [O artefato de saída](aba-conversao/artefato-de-saida.md).

**Encontrei um problema. Onde reporto?**
: Ver [Problemas conhecidos / feedback](feedback.md).
