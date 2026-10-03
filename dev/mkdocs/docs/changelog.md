# Notas de versão

O que muda entre um **pacote de teste** (`.zip`) e o próximo, do ponto de
vista de quem testa: o que apareceu de novo, o que mudou de lugar ou de
nome, e o que exige alguma ação sua. O histórico fino de desenvolvimento do
aplicativo não entra aqui.

Cada versão usa sempre as mesmas quatro seções — se alguma não aparece, é
porque não houve nada nela:

| Seção | O que entra |
|---|---|
| **Novidades** | recursos que não existiam na versão anterior |
| **Mudanças** | comportamento, nome de arquivo ou lugar que mudou |
| **Exige atenção** | o que pode afetar um fluxo que você já tinha, e o que fazer |
| **Limitações conhecidas** | o que ainda não funciona, declarado de propósito |

Este guia online acompanha sempre a versão mais recente do pacote — se você
está com um `.zip` mais antigo, algo aqui pode descrever recurso que a sua
versão ainda não tem.

---

## v0.3.0 — um aplicativo só

A mudança maior do projeto até agora: **a planilha Excel deixou de existir**
e a coleta de metadados passou a morar dentro do próprio aplicativo. E a
etapa final, antes uma aba à parte, virou uma **ação** — o botão
**Exportar…**.

### Novidades

- **Coleta** — cadastro de sessão, instrumento e espécimes, geração da tabela
  de leituras e salvamento, tudo dentro do `HerbFlow.exe`. É o que a planilha
  Excel fazia, agora nativo no app. Ver [Coleta](coleta/index.md).
- **Exportar…** — uma janela de tela única que **confere sozinha** a tabela e
  as leituras do equipamento e gera o artefato. Mostra as pendências com o que
  fazer, e permite escolher a organização das leituras **por sessão ou por
  taxonomia**. Ver [Exportar](exportar/index.md).
- **Pasta de trabalho viva** — o app acompanha `readings/` e `photos/` **enquanto
  você coleta**: mostra quantas leituras já têm arquivo, quais estão repetidas,
  sem arquivo principal ou sobrando, com duas colunas (Arquivos e Situação) no
  grid. Ver [Pasta de trabalho e leituras](coleta/pasta-de-trabalho.md).
- **Validação no grid** — células em vermelho (erro) e âmbar (aviso), número da
  linha colorido e um clique na barra de status que leva ao próximo problema, em
  vez de descobrir tudo só na exportação. Ver [Grid, validação e
  lote](coleta/grid-e-lote.md).
- **Foto do espécime + marcação do ponto de leitura**, com frente e verso, um
  alfinete desenhado pelo app, cinco modos de exibição e **cópias anotadas** na
  exportação, com um alvo legível por máquina. Ver [Fotos e
  marcadores](coleta/fotos-e-marcadores.md) e [Imagens anotadas](coleta/imagens-anotadas.md).
- **Tabela editável tipo planilha**, painel de flags e **modo rascunho** (gerar
  o lote sem Session ID).
- **Segurança do trabalho** — gravação segura da tabela, **cópia de recuperação**
  das alterações não salvas, **Salvar como…** (com cópia das leituras), aviso
  quando a tabela está numa pasta temporária ou dentro de um `.zip`, e um
  **registro do aplicativo** (`herbflow.log`) para enviar junto de um relato.
- **Campos novos** — `family` e `genus` (para a organização por taxonomia) e os
  campos da foto. Ver [Dicionário de campos](coleta/dicionario-de-campos.md).
- **Interface em português, inglês e espanhol**, inclusive a janela Exportar.
- **Leituras do ISC MetaScan 2.x** reconhecidas (o `_r` mudou de posição no
  nome do arquivo).
- **Lista para o equipamento** (`Sample ID`), opcional, para carregar no
  software do equipamento. Ver [Definições](coleta/definicoes.md).

### Mudanças

- **O pacote agora tem um arquivo só**: `HerbFlow.exe`. Antes eram dois
  artefatos (a planilha de metadados e o gerador de artefato).
- **A aba Conversão não existe mais.** Exportar é uma ação da Coleta, e **o
  console de texto saiu** — o que importa aparece na janela, o resto vai para o
  registro em disco.
- **Não precisa mais de Excel instalado**, nem desbloquear macro de arquivo
  baixado da internet — aquele aviso deixou de existir junto com a planilha.
- **Sem passo intermediário entre coleta e exportação**: a exportação lê a
  tabela que você salvou na Coleta. Não há mais exportar de um programa e
  reimportar no outro à mão.
- **As regras de preenchimento vêm de um dicionário central.** Casos que antes
  só a exportação acusava (como `projectId` ou `backgroundClass` vazios, ou
  `filename_prefix` repetido) agora aparecem no grid, na hora.
- **O guia foi reorganizado** em torno da Coleta e da Exportação. As seções
  antigas ("Aba Coleta", "Aba Conversão") não existem mais; no lugar delas há o
  [Guia rápido](guia-rapido.md) em formato de checklist e uma seção de
  referência para cada parte.

### Exige atenção

- **A planilha Excel (`herbflow_iHerbSpec.xlsm`) foi descontinuada.** Não é mais
  distribuída nem atualizada. Se você tem dados numa planilha do formato antigo,
  a janela Exportar ainda consegue lê-la (opção **Planilha de fora (formato
  antigo)**), mas toda coleta nova deve ser feita na Coleta.
- **Os scripts de importação em Python e R foram atualizados** para entender a
  coluna `folderpath` (exportação por taxonomia). Se você baixou a versão
  anterior, baixe de novo em [Carregando em Python ou R](exportar/carregar-em-python-r.md).
- **Links e favoritos antigos deste guia mudaram de endereço**, por causa da
  reorganização acima. O menu lateral e a busca continuam levando ao lugar certo.

### Limitações conhecidas

- **Sem dados de exemplo no pacote.** A fase de Coleta pode ser testada sem
  equipamento nenhum; para testar a exportação são necessários arquivos de
  leitura reais. Alguns `.csv` de uma coleta real serão oferecidos para download
  à parte — ainda não disponíveis.
- **O aplicativo não lê os alvos das imagens anotadas** — ele os desenha e
  exporta; a leitura é um exemplo à parte. Também não há ainda anotação de outros
  elementos na imagem nem várias fotos por espécime. A seção **Imagens** é só uma
  galeria e vem desligada.
- **Envio direto ao herbário INPA ainda não existe** — aparece como "em breve" na
  janela Exportar, e a busca automática na API ao cadastrar um espécime ainda
  não tem efeito.
- **Gráficos do Relatório Espectral só mostram leituras do InnoSpectra.** As
  duas pastas de artefato saem corretas para todos os equipamentos, mas o
  FieldSpec/ASD usa nomes de coluna diferentes e não aparece nos gráficos.
- **Relatório de rejeição ainda é texto simples** (`.md`), sem menu nem
  gráficos, diferente do relatório de sucesso.
- **Inglês e espanhol do relatório estão em rascunho** — o português é a versão
  de referência. Este guia está só em português.
- **Campos fixos no iHerbSpec v1.2.1.** Personalizar campos ou adicionar outros
  protocolos é objetivo do projeto, mas não existe nesta versão. Ver [Dicionário
  de campos](coleta/dicionario-de-campos.md).
- **A lista para o equipamento ainda não foi validada** com o software do
  equipamento.

---

## Versões anteriores

O registro detalhado começa na v0.3.0, acima. As versões anteriores, ambas
com a planilha Excel ainda no fluxo, foram:

- **v0.2.0** (2026-08-04) — `specimenIdClass` passou a ser coluna
  obrigatória (planilhas geradas antes disso são recusadas na conversão); o
  executável foi renomeado; os datasets de exemplo saíram do pacote.
- **v0.1.0** (2026-07-21) — primeiro pacote de teste publicado: planilha de
  metadados + gerador de artefato como dois programas separados.
