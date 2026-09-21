# Foto e marcação do ponto de leitura

Associe uma foto ao espécime e marque, na própria imagem, exatamente onde
cada leitura espectral foi feita — um jeito visual de conferir depois "essa
medição foi feita ali", sem depender só de uma descrição em texto.

## Como funciona

- **Uma foto por espécime**, compartilhada por todas as leituras dele.
- **Um marcador por leitura** — um ponto (x, y) na foto, indicando onde
  aquela medição específica foi feita. Leituras de referência
  (branco/preto/calibração) não têm marcador — não existe recorte de folha
  na foto para marcar.
- **Frente e verso** são distinguidos — o marcador sabe de qual lado da
  amostra ele está.
- **Zoom e navegação**: clique marca o ponto; arrastar navega pela imagem
  sem marcar por engano.

## Onde ficam as fotos

As fotos ficam numa pasta `photos/`, ao lado do arquivo da tabela — a
mesma lógica de portabilidade da pasta `readings/` (ver [Aba
Conversão](../aba-conversao/index.md)). A unidade de trabalho é a pasta
inteira: tabela + `photos/` (+ depois, `readings/`) viajando juntas se você
mover ou copiar para outro computador.

!!! info "A tabela é sempre a fonte da verdade"
    Se a pasta de fotos não acompanhar a tabela (por exemplo, ela foi movida
    sem a pasta `photos/` junto), o app mostra "foto não encontrada" — mas
    as marcações continuam intactas no dado, esperando a foto reaparecer no
    lugar certo. Nada se perde.

## Sem redução de qualidade na entrada

Diferente de um app de celular, a foto **não é reduzida** ao ser anexada —
se ela vier de uma estação fotográfica de herbário em alta resolução, essa
resolução é preservada. A rotação da câmera é corrigida automaticamente,
mas o restante do arquivo original é mantido como está sempre que possível.

!!! note "Mesmo conceito de um futuro app mobile"
    O ponto de leitura marcado aqui usa a mesma ideia de coordenada que um
    app mobile (em desenvolvimento à parte) também usa — para que, no
    futuro, dado marcado num aparelho possa ser entendido pelo outro sem
    conversão. O app mobile **não faz parte** deste `.exe` desktop.
