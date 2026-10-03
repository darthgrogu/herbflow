# Sessão e cadastro de espécimes

## Configuração de sessão e instrumento

Antes de cadastrar espécimes, clique na engrenagem (**Configurar**) da barra
de ações. Na aba **Sessão / Instrumento** você preenche os dados que valem
para o **lote inteiro**: projeto, identificador da sessão (`sessionId`),
operador e os dados do instrumento (nome, modelo, número de série). Esses
valores são copiados automaticamente para toda linha gerada depois — você não
digita de novo por espécime.

As outras abas da mesma janela:

- **Padrões** — valores que quase toda leitura repete (herbário, tipo de
  identificador, tecido, fundo, condições de armazenamento…).
- **Estrutura da Sessão** — a "receita" do lote: quais referências abrem e
  fecham a sessão, a cada quantos espécimes entra uma referência, e quantas
  leituras cada espécime recebe.
- **Campos do grid** — o que aparece no grid e em que ordem. Esconder um campo
  não o tira da tabela; só da tela.
- **Definições Gerais** — preferências do aplicativo (ver [Definições](definicoes.md)).

!!! warning "Projeto, sessão e instrumento em branco aparecem como erro"
    O identificador do projeto (`projectId`) entra no nome de arquivo do
    protocolo, e o nome, o modelo e o número de série do instrumento são
    obrigatórios. Se algum estiver em branco, o grid acusa o problema na hora
    (em vermelho), em vez de só descobrir na exportação.

!!! tip "Pode gerar o lote sem Session ID ainda"
    Se você quiser montar/revisar a tabela antes de decidir que a sessão de
    coleta já começou de verdade, dá para gerar o lote **sem Session ID**
    (modo rascunho) e atribuir um depois — selecione as linhas e use
    **Atribuir Session ID…**. Veja [Grid, validação e lote](grid-e-lote.md).

## Cadastro de espécimes

Pensado para o fluxo real de bancada: cadastre **um espécime de cada vez**.
No painel **Espécimes do lote**, digite (ou leia com o leitor de código de
barras) o **identificador** no campo "Identificador (código de barras)" e
clique em **Adicionar**. Não é preciso importar uma lista em massa de arquivo.

Cada espécime cadastrado aparece como um cartão com miniatura da foto, que
você pode reabrir e editar depois em **Editar espécime selecionado**:

- código do herbário, **família**, **gênero** e **nome científico**;
- qualificador (cf., aff.), determinador e data da identificação;
- a foto do espécime (botão **Foto…**) — veja [Fotos e marcadores](fotos-e-marcadores.md).

!!! info "Família e gênero são campos próprios do HerbFlow"
    Não fazem parte do protocolo iHerbSpec. Você digita (ou importa) — o app
    **nunca deduz** a família ou o gênero a partir do nome científico (em
    "Fabaceae sp.", por exemplo, a primeira palavra é a família). Servem para
    organizar as leituras por taxonomia na exportação.

!!! note "Busca automática na API do herbário INPA — em construção"
    O painel tem uma caixa "Buscar automaticamente na API do herbário INPA ao
    adicionar". Por enquanto ela **não tem efeito**: os campos continuam vindo
    em branco para preenchimento manual.

Com a sessão configurada e ao menos um espécime cadastrado, o próximo passo é
gerar a tabela de leituras esperadas — veja [Grid, validação e lote](grid-e-lote.md).
