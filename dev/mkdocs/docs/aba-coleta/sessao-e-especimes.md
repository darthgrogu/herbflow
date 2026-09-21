# Sessão e cadastro de espécimes

## Configuração de sessão e instrumento

Antes de cadastrar espécimes, abra a configuração de sessão/instrumento e
preencha os dados que valem para o **lote inteiro**: operador, dados do
instrumento (nome, modelo, número de série) e o identificador da sessão
(`sessionId`). Esses valores são copiados automaticamente para toda linha
gerada depois — você não digita de novo por espécime.

!!! tip "Pode gerar o lote sem Session ID ainda"
    Se você quiser montar/revisar a tabela antes de decidir que a sessão de
    coleta já começou de verdade, dá para gerar o lote em modo
    **rascunho**, sem Session ID — e atribuir um Session ID de verdade
    depois, quando estiver pronto para coletar. Veja [Grid e geração do
    lote](grid-e-lote.md).

## Cadastro de espécimes

Pensado para o fluxo real de bancada: cadastre **um espécime de cada vez**
— o campo de identificação aceita leitor de código de barras, sem precisar
importar uma lista em massa de arquivo. Cada espécime cadastrado aparece
como um cartão, que você pode reabrir e editar depois (por exemplo, para
corrigir a identificação da espécie, ou anexar/trocar a foto — veja [Foto e
marcação do ponto de leitura](foto-e-marcacao.md)).

Com sessão configurada e ao menos um espécime cadastrado, o próximo passo é
gerar a tabela de leituras esperadas — veja [Grid e geração do
lote](grid-e-lote.md).
