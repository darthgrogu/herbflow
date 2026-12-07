# Perguntas frequentes

Respostas rápidas para as dúvidas mais comuns de quem está começando.

**O Windows bloqueou a abertura do `HerbFlow.exe`. É vírus?**
: Não — é a falta de assinatura digital de código, um certificado pago que o
  projeto ainda não usa nesta fase de teste. O Windows está dizendo que não
  reconhece quem publicou o programa, não que encontrou algo malicioso. Siga
  em **Mais informações → Executar assim mesmo**, e veja o cuidado que vale
  ter em [Baixe o pacote](baixe-o-pacote.md#o-windows-vai-avisar-que-nao-conhece-este-programa).

**Preciso de internet para usar o HerbFlow?**
: Não: a coleta funciona 100% offline depois de baixado. Com internet, ao
  abrir, o app só pergunta ao GitHub se já existe uma versão mais nova e, se
  existir, avisa no rodapé — nenhum dado da sua coleta é enviado. Dá para
  desligar essa verificação em **⚙ Configurar → Definições Gerais →
  Atualizações**. Este guia é online — ele fica em constante atualização,
  então o pacote traz um atalho para a versão publicada em vez de uma cópia
  que envelheceria dentro do zip.

**Posso testar sem estar com o equipamento espectral?**
: Sim — iniciar um lote (sessão, espécimes, geração e salvamento da tabela)
  funciona sem equipamento e sem nenhuma leitura. Siga o
  [Guia rápido](guia-rapido.md).

**Preciso de Excel para usar o HerbFlow?**
: Não. A partir da v0.3, não existe mais planilha Excel — a coleta de
  metadados acontece direto no próprio `HerbFlow.exe`.

**O app mostra uma tabela com células vermelhas. O que fazer?**
: Vermelho é erro: falta preencher, ou o valor não serve (por exemplo,
  `30%` num campo numérico — ali vai só o número, `30`). Âmbar é só um
  aviso. Clique na contagem de erros da barra de status para ir ao próximo
  problema; passar o mouse no cabeçalho da coluna mostra a descrição e um
  exemplo do campo.

**Apareceu um aviso amarelo sobre pasta temporária, ou a tabela não reabriu sozinha.**
: Provavelmente a tabela foi aberta de dentro de um `.zip` ou de um anexo de
  e-mail — o Windows guarda isso numa pasta temporária e depois apaga.
  Extraia o pacote para uma pasta sua e use **Salvar em outra pasta…**.

**O app fechou e perdi alterações.**
: Ao abrir de novo, o HerbFlow oferece **recuperar as alterações não salvas**.

**Encontrei um problema. Onde reporto?**
: Veja [Feedback](feedback.md).
