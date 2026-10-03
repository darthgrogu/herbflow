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
  geração e salvamento da tabela) funciona sem nenhuma leitura. Só a
  **exportação** precisa de arquivos do equipamento. Ver
  [Guia rápido](guia-rapido.md).

**Como faço um primeiro teste antes de coletar pra valer?**
: Siga o [Guia rápido](guia-rapido.md) — uma sessão curta, um ou dois
  espécimes, poucas leituras. Serve para ver a Coleta e a exportação
  conversando antes de você depender delas numa coleta de verdade.

**Preciso de Excel para usar o HerbFlow?**
: Não. A partir da v0.3, não existe mais planilha Excel — a coleta de
  metadados acontece direto na Coleta do próprio `HerbFlow.exe`.

**Cadê a aba Conversão?**
: Ela deixou de existir. Exportar virou uma **ação**: o botão **Exportar…** da
  Coleta abre uma janela que confere tudo e gera o resultado. Ver
  [Exportar](exportar/index.md).

**O app mostra uma tabela com células vermelhas. O que fazer?**
: Vermelho é erro (impediria a exportação); âmbar é só aviso. Clique na
  contagem "N erro(s)" da barra de status para ir ao próximo problema. Ver
  [Grid, validação e lote](coleta/grid-e-lote.md).

**A tabela não reabriu sozinha / apareceu um aviso amarelo sobre pasta temporária.**
: Provavelmente a tabela foi aberta de dentro de um `.zip` ou de um anexo de
  e-mail — o Windows guarda isso numa pasta temporária e depois apaga.
  Extraia o pacote para uma pasta sua e use **Salvar em outra pasta…**. Ver
  [Grid, validação e lote](coleta/grid-e-lote.md#salvando-o-trabalho).

**O app fechou e perdi alterações.**
: Ao abrir de novo, o HerbFlow oferece **recuperar as alterações não salvas**
  (a cópia de recuperação vem ligada por padrão). Ver
  [Definições](coleta/definicoes.md#recuperacao-de-alteracoes).

**A conferência diz "leitura sem arquivo do equipamento", mas eu salvei a leitura.**
: Confira se o nome do arquivo **começa** com o `filename_prefix` da linha e se o
  arquivo está dentro de `readings/`, ao lado da tabela. Ver [Pasta de
  trabalho e leituras](coleta/pasta-de-trabalho.md).

**Por que a exportação produz duas pastas em vez de uma só?**
: Uma é o **bruto** (arquivos originais do equipamento, só renomeados —
  cópia de segurança fiel) e outra é o **limpo** (leituras unificadas,
  prontas para análise). Ver [O artefato de saída](exportar/artefato-de-saida.md).

**Posso organizar as leituras por espécie em vez de por sessão?**
: Sim — na janela Exportar, a linha **Organizar** permite escolher **Por
  taxonomia** (família › gênero › espécie). Ver [O artefato de
  saída](exportar/artefato-de-saida.md#como-as-leituras-sao-organizadas).

**O lote foi rejeitado. E agora?**
: Abra o `RELATORIO_REJEICAO.md` na pasta de saída — ele lista exatamente
  os motivos do bloqueio, linha por linha. Corrija e exporte de novo. Ver
  [O artefato de saída](exportar/artefato-de-saida.md).

**Posso misturar leituras de InnoSpectra e FieldSpec no mesmo lote?**
: Sim, a exportação aceita — as duas pastas de artefato saem corretas para os
  dois equipamentos. Mas os gráficos do relatório hoje só mostram as leituras
  do InnoSpectra: o FieldSpec/ASD usa nomes de coluna diferentes
  internamente. Ver [O artefato de saída](exportar/artefato-de-saida.md).

**O app lê os marcadores das fotos com inteligência artificial?**
: Não. O app desenha o marcador e exporta uma cópia anotada com um alvo legível
  por máquina, mas **a leitura desses alvos não faz parte do HerbFlow**. Ver
  [Imagens anotadas e leitura por máquina](coleta/imagens-anotadas.md).

**Encontrei um problema. Onde reporto?**
: Ver [Problemas conhecidos / feedback](feedback.md).
