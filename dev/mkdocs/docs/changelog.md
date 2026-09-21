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
e a coleta de metadados passou a morar dentro do próprio aplicativo.

### Novidades

- **Aba Coleta** — cadastro de sessão, instrumento e espécimes, geração da
  tabela de leituras e exportação, tudo dentro do `HerbFlow.exe`. É o que a
  planilha Excel fazia, agora nativo no app. Ver
  [Aba Coleta](aba-coleta/index.md).
- **Foto do espécime + marcação do ponto de leitura** — uma foto por
  espécime e um marcador por leitura, indicando na própria imagem onde
  aquela medição foi feita, com frente e verso distinguidos. Ver
  [Foto e marcação do ponto de leitura](aba-coleta/foto-e-marcacao.md).
- **Tabela editável tipo planilha** — preenchimento rápido de várias células,
  pintura de linha por cor para marcar o que já conferiu, colunas
  reorganizáveis/ocultáveis e descrição do campo ao passar o mouse no
  cabeçalho. Ver [Grid e geração do lote](aba-coleta/grid-e-lote.md).
- **Painel de flags** — marcação das observações de qualidade do tecido por
  categoria, sem navegar coluna por coluna.
- **Modo rascunho** — gerar o lote sem Session ID para revisar a tabela
  antes de decidir que a sessão começou de verdade.

### Mudanças

- **O pacote agora tem um arquivo só**: `HerbFlow.exe`. Antes eram dois
  artefatos (a planilha de metadados e o gerador de artefato).
- **Não precisa mais de Excel instalado**, nem desbloquear macro de arquivo
  baixado da internet — aquele aviso deixou de existir junto com a planilha.
- **Sem passo intermediário entre as duas etapas**: a tabela que a aba
  Conversão lê é a que a aba Coleta exporta. Não há mais exportar de um
  programa e reimportar no outro à mão.
- **O guia foi reorganizado** em torno das duas abas do app. A antiga
  sequência numerada de etapas ("Preparando a planilha", "Fazendo a
  coleta"…) não existe mais; no lugar dela há o
  [Guia rápido](guia-rapido.md) em formato de checklist, mais uma seção de
  referência por aba.

### Exige atenção

- **A planilha Excel (`herbflow_iHerbSpec.xlsm`) foi descontinuada.** Não é
  mais distribuída nem atualizada. Se você tem dados numa planilha do
  formato antigo, a aba Conversão ainda consegue lê-la (caminho de
  compatibilidade), mas toda coleta nova deve ser feita na aba Coleta.
- **Links e favoritos antigos deste guia podem ter mudado de endereço**, por
  causa da reorganização acima. O menu lateral e a busca continuam levando
  ao lugar certo.

### Limitações conhecidas

- **Sem dados de exemplo no pacote.** A fase de Coleta pode ser testada sem
  equipamento nenhum; para testar a conversão são necessários arquivos de
  leitura reais. Alguns `.csv` de uma coleta real serão oferecidos para
  download à parte — ainda não disponíveis.
- **Gráficos do Relatório Espectral só mostram leituras do InnoSpectra.** As
  duas pastas de artefato saem corretas para todos os equipamentos, mas o
  FieldSpec/ASD usa nomes de coluna diferentes e não aparece nos gráficos.
- **Relatório de rejeição ainda é texto simples** (`.md`), sem menu nem
  gráficos, diferente do relatório de sucesso.
- **Inglês e espanhol do relatório estão em rascunho** — o português é a
  versão de referência.
- **Campos fixos no iHerbSpec v1.2.1.** Personalizar campos ou adicionar
  outros protocolos é objetivo do projeto, mas não existe nesta versão. Ver
  [Dicionário de campos](aba-coleta/dicionario-de-campos.md).

---

## Versões anteriores

O registro detalhado começa na v0.3.0, acima. As versões anteriores, ambas
com a planilha Excel ainda no fluxo, foram:

- **v0.2.0** (2026-08-04) — `specimenIdClass` passou a ser coluna
  obrigatória (planilhas geradas antes disso são recusadas na conversão); o
  executável foi renomeado; os datasets de exemplo saíram do pacote.
- **v0.1.0** (2026-07-21) — primeiro pacote de teste publicado: planilha de
  metadados + gerador de artefato como dois programas separados.
