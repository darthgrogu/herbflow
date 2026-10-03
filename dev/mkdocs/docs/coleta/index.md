# Coleta — visão geral

A **Coleta** é a janela principal do HerbFlow: é onde você cadastra os
espécimes, monta a tabela de leituras, acompanha o que o equipamento já
gravou e, quando estiver pronto, aperta **Exportar…**. Não há outra tela para
"converter" depois — tudo parte daqui.

!!! info "Não existe mais a aba Conversão, nem a planilha Excel"
    Até a v0.2 a coleta de metadados era feita numa planilha Excel à parte, e
    na v0.3 inicial existia uma segunda aba, **Conversão**. Agora a Coleta
    ocupa a janela inteira e a geração do resultado virou uma ação — o botão
    **Exportar…** (ver [Exportar](../exportar/index.md)). Sem Excel, sem
    macro, sem arquivo separado para carregar depois.

## O que você vê na janela

- **Barra de ações** (no topo): abrir, salvar (💾) e **Salvar como…** a
  tabela, importar dados de versões antigas, fechar a tabela, a engrenagem de
  **configurações** e, à direita e em destaque, **Exportar…**.
- **Painel de espécimes** (à esquerda, recolhível — "Gerar lote"): onde você
  cadastra cada espécime e monta o lote de leituras.
- **O grid** (no centro): a tabela de leituras, editável como uma planilha.
- **Painel do espécime** (à direita, recolhível): a foto do espécime em foco e
  o ponto onde cada leitura foi feita.
- **Pasta de trabalho** (faixa logo abaixo da barra do grid): mostra, ao vivo,
  quantas leituras já têm arquivo do equipamento e quantas fotos a tabela usa.
- **Barra de status** (embaixo): contagem de sessões, espécimes, leituras,
  fotos, **erros** e **avisos** — clicar na contagem leva ao próximo problema.

!!! note "Uma lateral de ícones só aparece se você ligar a seção Imagens"
    Por padrão a Coleta tem uma seção só (a **Espectral**), então não há
    lateral de ícones. Quem liga a seção opcional **Imagens** em
    [Definições](definicoes.md) ganha uma lateral para alternar entre as duas.

## Nesta seção

- [Sessão e cadastro de espécimes](sessao-e-especimes.md) — os dados que valem
  para o lote inteiro, e como adicionar cada espécime.
- [Grid, validação e lote](grid-e-lote.md) — a tabela de leituras, como o app
  mostra o que está errado antes de exportar, e como salvar o trabalho.
- [Pasta de trabalho e leituras](pasta-de-trabalho.md) — onde ficam
  `readings/` e `photos/`, e como o app confere os arquivos do equipamento
  enquanto você coleta.
- [Fotos e marcadores](fotos-e-marcadores.md) — associe uma foto ao espécime e
  marque onde cada leitura foi feita.
- [Imagens anotadas e leitura por máquina](imagens-anotadas.md) — o que a
  exportação faz com os marcadores, e o que ela (ainda) não faz.
- [Dicionário de campos](dicionario-de-campos.md) — todos os campos da tabela,
  com descrição, tipo e regra de validação.
- [Definições](definicoes.md) — idioma, seções da Coleta, lista para o
  equipamento e recuperação de alterações.

Quando a tabela estiver pronta e as leituras estiverem na pasta de trabalho,
clique em **Exportar…** — a janela confere tudo sozinha antes de gerar o
resultado.
