# Guia rápido

Esta página é uma checklist — marque cada passo conforme for realizando.
Seu progresso fica salvo neste navegador, então você pode fechar e voltar
depois de onde parou.

Este é o caminho **mínimo**, não uma referência completa — cada seção linka
para a página de detalhe correspondente, pra quando você quiser aprofundar
em algum campo ou opção específica.

!!! tip "Não precisa estar com o equipamento para começar"
    Os passos **1 e 2** (baixar, configurar a sessão, cadastrar um espécime,
    gerar a tabela e salvá-la) rodam sem equipamento nenhum e sem nenhuma
    leitura — é a fase de **Coleta** inteira, testável em ~10 minutos, hoje, na
    sua mesa. Só os passos **3 e 4** (as leituras e a exportação) precisam de
    arquivos de leitura de verdade.

## 1. Baixar e abrir

- [ ] Baixe o pacote na [página de download](baixe-o-pacote.md).
- [ ] Extraia o `.zip` numa pasta local (ex.: `Documentos\HerbFlow\`) — **não**
      abra o programa de dentro do `.zip`.
- [ ] Abra `HerbFlow.exe`. A janela abre direto na **Coleta**.

!!! warning "O Windows bloqueou a abertura?"
    É esperado: o programa ainda não tem assinatura digital. Em
    **Mais informações → Executar assim mesmo** você segue em frente — a
    explicação completa (e o cuidado que vale ter) está em
    [Baixe o pacote](baixe-o-pacote.md#o-windows-vai-avisar-que-nao-conhece-este-programa).

!!! info "📸 Captura de tela pendente — `guia-rapido/janela-principal.png`"
    Quando a imagem existir em `assets/images/guia-rapido/janela-principal.png`,
    troque este bloco por:

    `![Janela principal do HerbFlow: a Coleta, com a barra de ações e o botão Exportar…](assets/images/guia-rapido/janela-principal.png)`

## 2. Coleta — registre um espécime de teste

- [ ] Clique na engrenagem (**Configurar**) e, na aba **Sessão / Instrumento**,
      preencha o projeto, o identificador da sessão (o botão **Gerar agora** cria um
      para você) e os dados do instrumento (nome, modelo, número de série). Não
      se preocupe em deixar tudo perfeito agora — dá pra editar depois. Clique em
      **Gravar**.
- [ ] No painel **Espécimes do lote**, cadastre **um único espécime** de teste:
      digite um identificador qualquer que você possa reconhecer depois e
      clique em **Adicionar**.
- [ ] *(Opcional, mas vale experimentar)*: anexe uma foto ao espécime (**Foto…**)
      e marque, na imagem, o ponto onde você "mediu".
- [ ] Clique em **Gerar lote…** e gere as leituras com esse único espécime,
      mantendo o Session ID atual. (Se preferir montar a tabela antes de ter uma
      sessão, dá para **gerar sem Session ID** e atribuir um depois.)
- [ ] Olhe o grid: células em **vermelho** são o que ainda falta; clique na
      contagem de erros na barra de status para ir ao próximo problema.
- [ ] Salve a tabela com o botão **💾** numa **pasta sua** (ex.:
      `Documentos\HerbFlow\teste1\`). Essa pasta passa a ser a **pasta de
      trabalho**.

!!! info "📸 Captura de tela pendente — `guia-rapido/coleta-grid.png`"
    Quando a imagem existir em `assets/images/guia-rapido/coleta-grid.png`,
    troque este bloco por:

    `![Coleta com um espécime cadastrado, o grid com algumas células em vermelho e a faixa da pasta de trabalho](assets/images/guia-rapido/coleta-grid.png)`

!!! success "Fim da parte que não depende de equipamento"
    Se você chegou até aqui, **já testou a fase de Coleta inteira** — e já tem
    um retorno útil para dar sobre ela, mesmo que pare neste ponto. O que vem a
    seguir (as leituras e a exportação) precisa de arquivos de um equipamento
    espectral.

## 3. Coloque uma leitura de exemplo na pasta de trabalho

A exportação espera uma pasta `readings/` com pelo menos um arquivo do seu
equipamento, cujo nome comece com o `filename_prefix` do espécime que você
acabou de cadastrar.

- [ ] Na faixa da pasta de trabalho (abaixo da barra do grid), clique em **criar
      a pasta readings/** — ou crie a subpasta `readings/` ao lado da tabela.
- [ ] Copie ali um ou dois arquivos de leitura reais do seu equipamento (mesmo
      que de outro teste antigo) — o que importa pro teste é só que o **prefixo
      do nome bata** com o `filename_prefix` do espécime.
- [ ] Veja a faixa se atualizar sozinha: ela mostra "readings/ N/N leituras com
      arquivo" e as colunas **Arquivos** e **Situação** do grid ficam verdes.

Se o nome não bater, sem problema: o app mostra a leitura como "sem arquivo" ou
"sobrando" — é só ajustar e a faixa atualiza.

!!! info "Não tem leituras à mão?"
    Alguns arquivos `.csv` de uma coleta real serão oferecidos para download à
    parte, justamente para permitir testar a exportação sem equipamento. Ainda
    não estão disponíveis — quando estiverem, o link aparece aqui e na página de
    [download](baixe-o-pacote.md). Até lá, a fase de Coleta (passos 1 e 2) já pode
    ser testada e comentada por completo.

## 4. Exportar — gere o artefato

- [ ] Clique em **Exportar…**, à direita da barra de ações.
- [ ] Espere a conferência automática: ela deve mostrar **✔ Pronto para
      exportar**, com seu espécime e "arquivos do equipamento: 1 de 1". Se
      aparecer uma pendência, clique no título dela para ver o que fazer.
- [ ] Clique em **Exportar** e espere as etapas terminarem.

!!! info "📸 Captura de tela pendente — `guia-rapido/exportar-pronto.png`"
    Quando a imagem existir em `assets/images/guia-rapido/exportar-pronto.png`,
    troque este bloco por:

    `![Janela Exportar com a conferência automática mostrando "Pronto para exportar"](assets/images/guia-rapido/exportar-pronto.png)`

## 5. Veja o resultado

- [ ] Na tela do resultado, clique em **Abrir pasta**.
- [ ] Clique em **Abrir relatório** (ou abra o `RELATORIO.html` no navegador) —
      confira o resumo e, se sua leitura tinha dado espectral de verdade, os
      gráficos do Relatório Espectral.

🎉 **Pronto — esse é o fluxo completo.** Da próxima vez, é a mesma sequência
com dados reais: sessão de verdade, quantos espécimes precisar, e as leituras
que o seu equipamento gerou de fato.

## Para aprofundar

- [Entendendo o fluxo](entendendo-o-fluxo.md) — o que o app faz e por quê.
- [Dicionário de campos](coleta/dicionario-de-campos.md) — o que cada campo do
  protocolo significa.
- [O artefato de saída](exportar/artefato-de-saida.md) — o que vem dentro da
  pasta gerada.
- Algo deu errado? Veja [Perguntas frequentes](faq.md) ou mande
  [feedback](feedback.md).
