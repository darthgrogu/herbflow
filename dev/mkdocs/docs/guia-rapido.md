# Guia rápido

Esta página é uma checklist — marque cada passo conforme for realizando.
Seu progresso fica salvo neste navegador, então você pode fechar e voltar
depois de onde parou.

Este é o caminho **mínimo**, não uma referência completa — cada seção linka
para a página de detalhe correspondente, pra quando você quiser aprofundar
em algum campo ou opção específica.

!!! tip "Não precisa estar com o equipamento para começar"
    Os passos **1 e 2** (baixar, configurar a sessão, cadastrar um espécime,
    gerar e exportar a tabela) rodam sem equipamento nenhum e sem nenhuma
    leitura — é a fase de **Coleta** inteira, testável em ~10 minutos, hoje,
    na sua mesa. Só os passos **3 a 5** (a conversão) precisam de arquivos de
    leitura de verdade.

## 1. Baixar e abrir

- [ ] Baixe o pacote na [página de download](baixe-o-pacote.md).
- [ ] Extraia o `.zip` numa pasta local (ex.: `Documentos\HerbFlow\`).
- [ ] Abra `HerbFlow.exe`. A janela abre com duas abas: **Coleta** e
      **Conversão**.

!!! warning "O Windows bloqueou a abertura?"
    É esperado: o programa ainda não tem assinatura digital. Em
    **Mais informações → Executar assim mesmo** você segue em frente — a
    explicação completa (e o cuidado que vale ter) está em
    [Baixe o pacote](baixe-o-pacote.md#o-windows-vai-avisar-que-nao-conhece-este-programa).

!!! info "📸 Captura de tela pendente — `guia-rapido/janela-principal.png`"
    Quando a imagem existir em `assets/images/guia-rapido/janela-principal.png`,
    troque este bloco por:

    `![Janela principal do HerbFlow, com as abas Coleta e Conversão](assets/images/guia-rapido/janela-principal.png)`

## 2. Aba Coleta — registre um espécime de teste

- [ ] Abra a configuração de sessão/instrumento e preencha os dados básicos
      (operador, instrumento) — não se preocupe em deixar tudo perfeito
      agora, dá pra editar depois.
- [ ] Cadastre **um único espécime** de teste (nome/código qualquer que você
      possa reconhecer depois).
- [ ] *(Opcional, mas vale experimentar)*: anexe uma foto ao espécime e
      marque, na imagem, o ponto onde você "mediu".
- [ ] Gere o lote (**Gerar Lote**) com esse único espécime — escolha a opção
      de gerar **sem Session ID** se ainda não tiver uma sessão de coleta de
      verdade rodando; você pode atribuir uma depois.
- [ ] Exporte a tabela (arquivo `.herbflow.json` + planilha).

!!! info "📸 Captura de tela pendente — `guia-rapido/aba-coleta.png`"
    Quando a imagem existir em `assets/images/guia-rapido/aba-coleta.png`,
    troque este bloco por:

    `![Aba Coleta com um espécime cadastrado e uma foto marcada](assets/images/guia-rapido/aba-coleta.png)`

!!! success "Fim da parte que não depende de equipamento"
    Se você chegou até aqui, **já testou a fase de Coleta inteira** — e já
    tem um retorno útil para dar sobre ela, mesmo que pare neste ponto. O
    que vem a seguir (a conversão) precisa de arquivos de leitura de um
    equipamento espectral.

## 3. Prepare uma leitura de exemplo

O gerador de artefato espera uma pasta `readings/` com pelo menos um arquivo
do seu equipamento, cujo nome comece com o `filename_prefix` do espécime que
você acabou de cadastrar.

- [ ] Crie uma subpasta `readings/` ao lado da tabela exportada.
- [ ] Copie ali um ou dois arquivos de leitura reais do seu equipamento
      (mesmo que de outro teste antigo) — o que importa pro teste é só que o
      **prefixo do nome bata** com o `filename_prefix` do espécime.

Se o nome não bater, sem problema: o Passo 2 da aba Conversão (próximo passo)
avisa isso antes de gerar qualquer coisa — é só ajustar e tentar de novo.

!!! info "Não tem leituras à mão?"
    Alguns arquivos `.csv` de uma coleta real serão oferecidos para download
    à parte, justamente para permitir testar a conversão sem equipamento.
    Ainda não estão disponíveis — quando estiverem, o link aparece aqui e na
    página de [download](baixe-o-pacote.md). Até lá, a fase de Coleta
    (passos 1 e 2) já pode ser testada e comentada por completo.

## 4. Aba Conversão — gere o artefato

- [ ] Na aba **Conversão**, aponte para a pasta onde estão a tabela e a
      `readings/`.
- [ ] Confira o resumo da pré-checagem — deve mostrar seu espécime com
      status OK.
- [ ] Clique em gerar o artefato.

!!! info "📸 Captura de tela pendente — `guia-rapido/aba-conversao.png`"
    Quando a imagem existir em `assets/images/guia-rapido/aba-conversao.png`,
    troque este bloco por:

    `![Aba Conversão com a pré-checagem OK, pronta para gerar](assets/images/guia-rapido/aba-conversao.png)`

## 5. Veja o resultado

- [ ] Abra a pasta de saída gerada.
- [ ] Abra o `RELATORIO.html` no navegador — confira o resumo e, se sua
      leitura tinha dado espectral de verdade, os gráficos do Relatório
      Espectral.

🎉 **Pronto — esse é o fluxo completo.** Da próxima vez, é a mesma sequência
com dados reais: sessão de verdade, quantos espécimes precisar, e as
leituras que o seu equipamento gerou de fato.

## Para aprofundar

- [Entendendo o fluxo](entendendo-o-fluxo.md) — o que o app faz e por quê.
- [Dicionário de campos](aba-coleta/dicionario-de-campos.md) — o que cada
  campo do protocolo significa.
- [O artefato de saída](aba-conversao/artefato-de-saida.md) — o que vem
  dentro da pasta gerada.
- Algo deu errado? Veja [Perguntas frequentes](faq.md) ou mande
  [feedback](feedback.md).

---

!!! warning "Nota para quem revisar este guia (mantenedor)"
    Os nomes exatos de botões/diálogos acima (ex.: "Gerar Lote", "gerar sem
    Session ID") foram escritos a partir do histórico de decisões do app, sem
    acesso à interface rodando de verdade nesta sessão — vale conferir cada
    rótulo contra o app real antes de considerar esta página pronta pra
    publicar.
