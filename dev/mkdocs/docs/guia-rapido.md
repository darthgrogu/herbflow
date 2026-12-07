# Guia rápido

Do download à sua primeira tabela de coleta, em poucos minutos. Marque cada
passo conforme for realizando — seu progresso fica salvo neste navegador, então
você pode fechar a página e voltar depois de onde parou.

!!! tip "Não precisa de equipamento nem de leituras"
    Tudo aqui roda na sua mesa, sem o equipamento espectral e sem nenhum arquivo
    de leitura. O objetivo é só você baixar o HerbFlow, abri-lo e iniciar o seu
    primeiro lote.

## 1. Baixe e coloque numa pasta sua

- [ ] Baixe o pacote na [página de download](baixe-o-pacote.md).
- [ ] Extraia o `.zip` numa **pasta do seu computador** (por exemplo,
      `Documentos\HerbFlow\`). Não abra o programa de dentro do `.zip`.
- [ ] Abra o `HerbFlow.exe`. A janela abre direto na **Coleta**.

!!! warning "O Windows bloqueou a abertura?"
    É esperado: o programa ainda não tem assinatura digital. Em
    **Mais informações → Executar assim mesmo** você segue em frente — a
    explicação completa está em
    [Baixe o pacote](baixe-o-pacote.md#o-windows-vai-avisar-que-nao-conhece-este-programa).

<figure markdown="span">
  ![Janela principal do HerbFlow aberta na Coleta, ainda sem nenhuma tabela](assets/images/screenshots/guia-passo1.3-janela-principal-vazia.png){ loading=lazy }
  <figcaption>O HerbFlow abre direto na Coleta: espécimes do lote à esquerda, o grid da tabela à direita.</figcaption>
</figure>

## 2. Inicie um novo lote

Um **lote** é a tabela de leituras que você vai coletar: uma linha para cada
leitura prevista, já com os campos preenchidos. Para iniciar o primeiro:

- [ ] Clique na engrenagem **⚙** (Configurar) e, em **Sessão / Instrumento**,
      preencha o projeto, o identificador da sessão (o botão **Gerar agora** cria
      um para você) e os dados do instrumento. Clique em **Gravar**. Não precisa
      ficar perfeito — dá para editar depois.
- [ ] No painel **Espécimes do lote**, digite o identificador de um espécime
      qualquer (um de teste serve) e clique em **Adicionar**.
- [ ] *(Opcional)* Clique num espécime da lista e use **Foto…** para anexar uma
      imagem dele.
- [ ] Clique em **Gerar lote…** e confirme em **Gerar**.

      <figure markdown="span">
        ![Dois espécimes na lista, com foto, e a janela Gerar lote aberta, com setas para os botões Gerar lote… e Gerar](assets/images/screenshots/guia-pass2-gerar-lote.png){ loading=lazy }
        <figcaption>Com os espécimes na lista, <strong>Gerar lote…</strong> abre a confirmação: a prévia diz quantas linhas serão criadas.</figcaption>
      </figure>

- [ ] Confira o lote no grid: uma linha para cada leitura prevista. Células em
      **vermelho** são o que ainda falta preencher.

      <figure markdown="span">
        ![Grid com uma linha por leitura prevista e o aviso de lote gerado com sucesso](assets/images/screenshots/guia-passo2-lote-gerado.png){ loading=lazy }
        <figcaption>O lote gerado: referências da sessão no topo e, para cada espécime, as leituras previstas.</figcaption>
      </figure>

## 3. Salve a tabela — ela define a sua pasta de trabalho

- [ ] Clique em **💾** (Salvar) e grave a tabela numa **pasta nova, só sua**
      (por exemplo, `Documentos\HerbFlow\minha_coleta\`).

Essa pasta passa a ser a **pasta de trabalho** do lote: é nela que o HerbFlow
procura as leituras e guarda as fotos.

## 4. Veja como a pasta fica

Ao longo da coleta, a sua pasta de trabalho fica com esta estrutura:

```
minha_coleta/                  ← pasta de trabalho (a que você escolheu)
├── coleta.csv                 ← a tabela: a planilha base do Módulo espectral
├── readings/                  ← Módulo espectral: leituras do equipamento
└── photos/                    ← Módulo de Imagens: fotos dos espécimes
```

- **A tabela** (`.csv` ou `.xlsx`) é a planilha base: uma linha por leitura, com
  todos os metadados. É a única que existe logo depois de salvar.
- **`readings/`** é onde vão os arquivos que o **equipamento espectral** gera
  durante a coleta. O HerbFlow mostra, logo abaixo do grid, uma faixa com o
  botão **criar a pasta readings/**. Você coloca os arquivos ali do jeito que o
  equipamento os salvou — sem renomear.
- **`photos/`** é cuidada pelo próprio app: ela aparece quando você anexa fotos
  aos espécimes e salva a tabela, e guarda as imagens junto dela.

Tabela, `readings/` e `photos/` formam uma unidade — se você mover ou copiar a
pasta de trabalho inteira para outro computador, tudo vai junto.

<figure markdown="span">
  ![Pasta de trabalho aberta no Explorer, com a tabela e as pastas readings e photos](assets/images/screenshots/pasta-de-trabalho.png){ loading=lazy }
  <figcaption>A pasta de trabalho no Explorer: a tabela, <code>readings/</code> e <code>photos/</code>.</figcaption>
</figure>

🎉 **Pronto — você iniciou o seu primeiro lote.** A partir daqui é coletar:
usar os espécimes e a tabela como guia, salvar as leituras do equipamento em
`readings/` e, ao final, exportar o artefato com o botão **Exportar…**.

Algo deu errado, ou ficou confuso? Mande um [feedback](feedback.md) — é
exatamente o que este teste procura.
