# Fotos e marcadores

Associe uma foto ao espécime e marque, na própria imagem, exatamente onde cada
leitura espectral foi feita — um jeito visual de conferir depois "essa medição
foi feita ali", sem depender só de uma descrição em texto.

## Como funciona

- **Uma foto por espécime**, compartilhada por todas as leituras dele. Anexe
  pelo botão **Foto…** do cadastro, ou **Adicionar foto** no painel do espécime.
- **Um marcador por leitura** — um ponto (x, y) na foto, indicando onde aquela
  medição específica foi feita. Leituras de referência (branco/preto/calibração)
  não têm marcador — não existe recorte de folha na foto para marcar.
- **Frente e verso** são distinguidos — o marcador sabe de qual lado da amostra
  ele está (botão **Frente / Verso**, ou a tecla **F**).
- **Zoom e navegação**: clique marca o ponto; arrastar navega pela imagem sem
  marcar por engano. Há botões para aproximar, afastar, enquadrar a foto
  inteira e abrir em tela cheia.
- **Fluidez**: com **Avançar** ligado, depois de marcar um ponto o app vai
  sozinho para a próxima leitura ainda não marcada (as de referência são
  puladas). Atalhos, com o foco na foto: `←` `→` troca de leitura, `F`
  frente/verso, clique direito sobre o ponto apaga a marcação, `Esc` fecha a
  tela cheia.
- **Trocar a foto apaga as marcações** daquele espécime — as coordenadas são
  pixels *daquela* imagem, e numa foto nova apontariam para o lugar errado. O
  app avisa e pede confirmação antes.

## Como o marcador aparece

O marcador é um **alfinete** desenhado pelo próprio app, com cor e forma por
**classe de alvo** (`targetClass`) — o botão **Legenda** mostra qual cor/forma
corresponde a cada classe. No verso, o alfinete aparece com a cabeça listrada e
a agulha tracejada. Passar o mouse sobre um marcador o "levanta" e mostra a
etiqueta (por exemplo, "AD1").

O seletor **Marcadores** escolhe o que desenhar em cada leitura marcada:

| Modo | O que mostra |
|---|---|
| **Alfinete** | só o alfinete |
| **Alfinete + etiqueta** (padrão) | alfinete e a etiqueta da leitura |
| **Só etiqueta** | um ponto na cor da classe, com a etiqueta |
| **Alvo (exportação)** | uma prévia de como o ponto sai colado na imagem anotada da exportação |
| **Ocultar** | nenhum marcador |

A escolha vale para o painel e para a tela cheia, e fica salva.

## Onde ficam as fotos

Ao anexar, o app guarda uma cópia da foto num **armazém provisório** — o
original pode ser movido ou apagado depois. Ao **salvar a tabela**, as fotos
que ela usa são copiadas para a pasta `photos/` ao lado dela. A unidade de
trabalho é a [pasta de trabalho](pasta-de-trabalho.md) inteira: tabela +
`photos/` + `readings/` viajando juntas se você mover ou copiar para outro
computador. Em **Definições** há um botão para abrir o armazém e uma opção de
limpar automaticamente as fotos sem uso.

!!! info "A tabela é sempre a fonte da verdade"
    Se a pasta de fotos não acompanhar a tabela (por exemplo, ela foi movida
    sem a pasta `photos/` junto), o app mostra "foto não encontrada na pasta
    photos" — mas as marcações continuam intactas no dado, esperando a foto
    reaparecer no lugar certo. Nada se perde.

## Sem redução de qualidade na entrada

Diferente de um app de celular, a foto **não é reduzida** ao ser anexada — se
ela vier de uma estação fotográfica de herbário em alta resolução, essa
resolução é preservada. A rotação da câmera (EXIF) é corrigida na entrada, e o
restante do arquivo original é mantido como está sempre que possível.

!!! note "Mesmo conceito de um futuro app mobile"
    O ponto de leitura marcado aqui usa a mesma ideia de coordenada que um app
    mobile (em desenvolvimento à parte) também usa — para que, no futuro, dado
    marcado num aparelho possa ser entendido pelo outro sem conversão. O app
    mobile **não faz parte** deste `.exe` desktop.

Para o que a exportação faz com esses marcadores, veja [Imagens anotadas e
leitura por máquina](imagens-anotadas.md).
