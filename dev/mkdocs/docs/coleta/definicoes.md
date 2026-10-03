# Definições

As **Definições Gerais** guardam preferências do HerbFlow que **não dependem
da sessão nem do lote atual**. Para chegar lá, clique na engrenagem
(**Configurar**) na barra de ações e abra a aba **Definições Gerais**; clique em
**Gravar** para aplicar.

## Idioma

O aplicativo está disponível em **português, inglês e espanhol**. A escolha vale
para os botões, as janelas e as mensagens do app (inclusive a janela Exportar)
e também para os comentários e exemplos que aparecem ao passar o mouse sobre o
cabeçalho de uma coluna. A troca vale ao reabrir a tela de configuração, e a
Coleta é reconstruída no idioma novo.

!!! note "Este guia ainda está só em português"
    A tradução do guia online ainda não existe — veja o seletor de idioma
    (desabilitado) no cabeçalho do site.

## Ajuda

**Mostrar dicas de ajuda ao passar o mouse nos botões** — liga/desliga os
textos explicativos que aparecem sobre os botões da barra de ações.

## Seções da Coleta

Escolhe quais seções aparecem na Coleta:

- **Espectral** — a tabela de leituras, os espécimes e a marcação na foto. É a
  base da exportação nesta versão e fica **sempre ativa**.
- **Imagens** — uma galeria das fotos da tabela. Vem **desligada**; ligue aqui
  se quiser experimentar (veja [Imagens anotadas](imagens-anotadas.md#a-secao-imagens-opcional)).
  Com mais de uma seção, aparece a lateral de ícones à esquerda.

## Fotos dos espécimes

O app guarda uma cópia de cada foto anexada num **armazém provisório** (o
original pode ser movido ou apagado). Ao salvar a tabela, as fotos que ela usa
são copiadas para a pasta `photos/` ao lado dela — é essa pasta que viaja com o
seu trabalho. Aqui você pode **abrir a pasta de fotos** e escolher **limpar
automaticamente as fotos sem uso** do armazém (as que nem o cadastro nem a
tabela aberta usam). Tabelas já salvas não são afetadas.

## Lista para o equipamento

**Ao salvar, gravar também a lista de amostras para o software do equipamento
(Sample ID)** — gera `<tabela>_equipment.csv` ao lado da tabela, com a coluna
`Sample ID` igual ao `filename_prefix` de cada linha, regravado a cada
salvamento. **Desligado por padrão.** Detalhes em [Pasta de trabalho e
leituras](pasta-de-trabalho.md#lista-para-o-equipamento-sample-id).

## Recuperação de alterações

Com esta opção **ligada por padrão**, o HerbFlow guarda uma **cópia de
recuperação** das alterações ainda não salvas — a cada minuto, e só enquanto há
alteração pendente. A **sua tabela nunca é tocada** por essa cópia, então
"fechar sem salvar" continua valendo.

Se o app fechar de forma inesperada, na próxima abertura ele pergunta **"Recuperar
alterações não salvas?"**, mostrando a hora e o número de linhas. Respondendo
**Sim**, as linhas voltam ao grid como alteração não salva — confira e salve (💾).
Respondendo **Não**, a cópia é apagada. Ao salvar ou fechar normalmente, a cópia
também é apagada.

## O registro do aplicativo

Se algo inesperado acontecer, o HerbFlow continua aberto, mantém as suas
alterações na tela e **registra os detalhes do erro** em um arquivo de texto —
`%APPDATA%\HerbFlow\logs\herbflow.log`. Se puder, envie esse arquivo junto
com o relato do que estava fazendo (veja [Feedback](../feedback.md)).
