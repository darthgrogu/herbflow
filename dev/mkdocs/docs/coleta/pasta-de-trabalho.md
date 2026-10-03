# Pasta de trabalho e leituras

A coleta em si — como operar o equipamento, a ordem das medições, os cuidados
de cada tecido — depende do **protocolo de cada projeto ou herbário** e do
modelo de equipamento. Este guia **não prescreve** esse procedimento: ele varia
demais entre projetos, e cada equipe já segue o seu.

O que o HerbFlow precisa, para você coletar com tranquilidade e exportar sem
surpresa, são duas coisas:

1. **Uma pasta de trabalho**, com as leituras do equipamento numa subpasta
   `readings/`.
2. **A correspondência do `filename_prefix`** — para cada leitura, o valor da
   coluna `filename_prefix` na tabela precisa corresponder ao(s) arquivo(s)
   que o equipamento gera.

!!! example "Uma coleta real: iHerbSpec + InnoSpectra + INPA"
    O exemplo principal deste guia é uma coleta real, feita em parceria com o
    herbário do **INPA**, seguindo o protocolo **iHerbSpec** e usando o
    equipamento **InnoSpectra (NIR-S-G1)** — é justamente esse tipo de coleta
    que gera os dados usados para testar o fluxo de ponta a ponta.

    O passo a passo detalhado do protocolo de coleta do INPA, e o link para a
    publicação do protocolo iHerbSpec, serão adicionados aqui quando
    disponíveis. O HerbFlow não está preso a este protocolo específico — se o
    seu projeto usa este fluxo com outro protocolo e você quer que ele apareça
    aqui como referência, veja [Feedback](../feedback.md).

## A pasta de trabalho

A **pasta de trabalho é a pasta onde você salva a tabela**. Salvar a tabela é
o que define essa pasta — por isso, antes do primeiro salvamento, a faixa da
pasta de trabalho mostra "Definir pasta de trabalho…". Dentro dela o app
procura sozinho:

```
minha_coleta/                  ← pasta de trabalho (onde a tabela está salva)
├── tabela.xlsx (ou .csv)
├── readings/                  ← leituras do equipamento
└── photos/                    ← fotos dos espécimes (o app cuida desta)
```

- **Deixe `readings/` ao lado da tabela.** Se ela ainda não existe, a faixa
  oferece **criar a pasta readings/**.
- **Subpastas são aceitas** — se preferir organizar por dia de coleta, a busca
  considera todos os níveis dentro de `readings/`.
- **Você não renomeia nada** — os arquivos entram na pasta exatamente como o
  equipamento os salva.
- **A pasta é a unidade de trabalho.** Tabela + `readings/` + `photos/` viajam
  juntas se você mover ou copiar para outro computador (ou use **Salvar
  como…**, que oferece copiar as leituras).

## O app confere os arquivos enquanto você coleta

Logo abaixo da barra do grid há uma faixa com o resumo da pasta de trabalho,
atualizada **automaticamente a cada poucos segundos** — um arquivo novo que
chega em `readings/` é reconhecido em instantes:

> `readings/ 42/44 leituras com arquivo · 1 repetida · 3 sobrando    photos/ 12 · 1 faltando`

O resumo fica **vermelho** quando algo precisa de atenção (leitura repetida,
sem arquivo principal, arquivo sobrando, foto faltando); passe o mouse para ver
o detalhe. Os controles da faixa:

- **Clicar no nome da pasta** abre-a no Explorer.
- **automático** — liga/desliga a verificação periódica. Desligada, a
  verificação só acontece no botão **↻** (e ao abrir ou salvar a tabela).
- **colunas no grid** — mostra ou esconde duas colunas calculadas no grid
  (ver abaixo). Escondidas, a situação continua na faixa e no painel do espécime.

### Colunas "Arquivos" e "Situação"

Com a pasta de trabalho e `readings/` existindo, o grid ganha, no início, duas
colunas **só de leitura**, com cor por situação:

| Cor | Situação |
|---|---|
| Verde | Arquivos do equipamento encontrados — OK |
| Âmbar | Falta a reflectância (`_r`) — o arquivo principal existe |
| Cinza | Ainda sem arquivo do equipamento (normal durante a coleta) |
| Laranja | Há arquivos, mas falta o arquivo **principal** |
| Roxo | Leitura **repetida** — dois arquivos disputam o mesmo lugar |

Essas colunas são uma função do app, não dado da tabela: **nunca entram na
tabela salva nem na exportação**. O mesmo andamento aparece no painel do
espécime em foco ("arquivos: OK (3) · espécime: 8 de 12 leituras com arquivo").

## O nome na tabela é um prefixo, não o nome final do arquivo

A coluna `filename_prefix` é o valor que identifica a linha — por exemplo
`INPA003_AB_0001`. Mas o **software do próprio equipamento**, ao salvar,
costuma acrescentar informação ao nome físico do arquivo (configuração do
equipamento, data e hora) — então o arquivo que aparece em `readings/` quase
sempre tem um nome mais longo, por exemplo
`INPA003_AB_0001_FolHerbario_20260528_113525.csv`.

**Isso é esperado e não precisa de correção manual.** O HerbFlow faz uma
**busca por prefixo**: procura em `readings/` todo arquivo cujo nome *comece*
com o valor de `filename_prefix`, não importa o que venha depois.

!!! tip "A regra prática, durante a coleta"
    Garanta que o começo do nome do arquivo salvo pelo equipamento seja
    exatamente o `filename_prefix` da linha correspondente. O que o equipamento
    acrescenta depois (carimbo de data, configuração) pode ficar — só o
    **prefixo** precisa bater. Não renomeie os arquivos: deixe-os como o
    equipamento salvou.

### Lista para o equipamento (Sample ID)

Alguns softwares de equipamento carregam uma **lista de amostras** e usam cada
valor como guia do nome do arquivo. Se você ligar a opção **Lista para o
equipamento** em [Definições](definicoes.md), o HerbFlow grava, a cada
salvamento, um arquivo `<tabela>_equipment.csv` ao lado da tabela, com a coluna
**Sample ID** igual ao `filename_prefix` de cada linha. É um recurso novo,
**desligado por padrão**, ainda em validação com o software do equipamento.

## Uma leitura pode gerar um ou vários arquivos

A correspondência não é sempre 1-para-1 — depende do equipamento. O HerbFlow
não conta arquivos: cada arquivo ocupa um *tipo* (principal, reflectância…), e
só há "leitura repetida" quando **dois arquivos disputam o mesmo tipo** (por
exemplo, uma amostra lida duas vezes gera dois principais).

### InnoSpectra (NIR-S-G1)

Para um mesmo `filename_prefix`, o equipamento pode gerar até 5 arquivos, todos
com o mesmo prefixo:

| Arquivo | Conteúdo | Entra no artefato limpo? |
|---|---|---|
| principal (`.csv` sem sufixo) | Arquivo base: comprimento de onda, absorbância e sinais brutos de referência/amostra | Sim |
| reflectância (`_r`) | Reflectância | Sim (unida ao base) |
| absorbância (`_a`) | Absorbância — redundante com o base | Não (preservado no bruto) |
| intensidade (`_i`) | Intensidade — redundante com o base | Não (preservado no bruto) |
| `.dat` | Formato binário próprio do fabricante | Não (preservado no bruto, nunca lido como espectro) |

Nem toda leitura vai ter os 5 — depende de quais opções estavam marcadas no
software do equipamento. O comum é sair pelo menos o arquivo base.

!!! note "A posição do `_r` mudou no software novo (ISC MetaScan 2.x)"
    Nas versões antigas o sufixo vinha no **fim** do nome
    (`..._235734_r.csv`); no **MetaScan 2.x** ele vem **antes** do carimbo de
    data e hora (`..._C23R016_r_20261002_110559.csv`). O HerbFlow reconhece os
    **dois** formatos.

### ASD FieldSpec

Um único arquivo binário `.asd` por leitura — já traz o sinal do alvo e da
referência juntos, sem arquivos separados por sufixo.

## Misturando equipamentos no mesmo lote

O HerbFlow decide qual equipamento usar olhando o campo `instrumentModel`
preenchido na tabela para cada linha — **não** a extensão do arquivo. Um mesmo
lote pode ter leituras dos dois equipamentos, desde que o `instrumentModel` de
cada linha esteja correto. Na janela [Exportar](../exportar/index.md) é possível
forçar o equipamento (em "Mais opções") se ele não for reconhecido.
