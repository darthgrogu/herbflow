# Imagens anotadas e leitura por máquina

Esta página explica, sem rodeios, o que o HerbFlow **faz** com os pontos que
você marca nas fotos, e o que ele **ainda não faz**.

## O que o HerbFlow faz

Quando você exporta, o app pode gerar, junto de cada foto, uma **cópia
anotada** com os pontos marcados. É a caixa **Fotos com os pontos marcados**
da janela [Exportar](../exportar/index.md) (ligada por padrão). As cópias ficam
em `photos/annotated/`, com o mesmo nome da foto original.

Na cópia anotada, cada leitura marcada recebe um **alvo**: um anel com uma
pequena **janela transparente no centro**, que deixa o tecido visível — o
**centro da janela é o ponto da leitura**. Ao lado, uma etiqueta legível por
pessoas (por exemplo, "AD1").

O anel em volta carrega um **código**: a classe do alvo, a face (frente ou
verso) e o índice da leitura, com uma verificação de erro. Foi desenhado para
ser lido **sem depender de cor** — funciona até em preto e branco. A ideia é
que uma pessoa veja a etiqueta e que um programa consiga achar o alvo e
recuperar, só pela imagem, onde a leitura foi feita e qual era ela.

Duas garantias importantes:

- **A cópia anotada tem exatamente a mesma grade de pixels da foto original** —
  nunca é reduzida nem girada. Por isso o centro de cada alvo corresponde
  direto ao `markerX`/`markerY` da foto original.
- **A foto original continua intacta** no artefato. Se a anotação de uma foto
  falhar, isso vira um aviso no relatório (não bloqueia a exportação).

O tamanho do alvo é proporcional à foto (cerca de 2,6% do menor lado) e nunca
menor que um mínimo, para continuar legível mesmo com compressão JPEG.

No visualizador de fotos, o modo **Alvo (exportação)** do seletor de
marcadores mostra uma prévia de como o ponto vai sair colado na imagem.

## O que o HerbFlow ainda não faz

!!! warning "O aplicativo não lê os alvos"
    A **leitura** dos alvos (achar o anel na imagem e decodificar o código)
    **não faz parte do HerbFlow.exe**. Ela existe apenas como um exemplo de
    demonstração mantido à parte do aplicativo, usado para validar o desenho do
    alvo. O app desenha e exporta; quem for processar as imagens anotadas
    precisa de um programa próprio para isso.

Também **não existe ainda**:

- **anotação de outros elementos na imagem** (caixas, regiões, pontos em flores
  e frutos) — hoje o único marcador é o ponto de cada leitura espectral;
- **várias fotos por espécime**;
- **detecção automática** de nada na foto.

Esses itens fazem parte da direção do projeto, não desta versão.

## A seção Imagens (opcional)

Existe uma seção **Imagens**, hoje uma simples **galeria** das fotos da tabela
(espécimes à esquerda, miniaturas no centro, foto grande à direita, sem
marcadores). Ela vem **desligada por padrão** — se quiser ver, ligue em
[Definições](definicoes.md). O ponto de cada leitura continua sendo marcado na
seção Espectral.
