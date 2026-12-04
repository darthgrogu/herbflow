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

!!! info "📸 Captura de tela pendente — `guia-rapido/janela-principal.png`"
    Quando a imagem existir em `assets/images/guia-rapido/janela-principal.png`,
    troque este bloco por:

    `![Janela principal do HerbFlow aberta na Coleta, ainda sem nenhuma tabela](assets/images/guia-rapido/janela-principal.png)`

## 2. Inicie um novo lote

Um **lote** é a tabela de leituras que você vai coletar: uma linha para cada
leitura prevista, já com os campos preenchidos. Para iniciar o primeiro:

- [ ] Clique na engrenagem **⚙** (Configurar) e, em **Sessão / Instrumento**,
      preencha o projeto, o identificador da sessão (o botão **Gerar agora** cria
      um para você) e os dados do instrumento. Clique em **Gravar**. Não precisa
      ficar perfeito — dá para editar depois.
- [ ] No painel **Espécimes do lote**, digite o identificador de um espécime
      qualquer (um de teste serve) e clique em **Adicionar**.
- [ ] Clique em **Gerar lote…**. A tabela aparece no grid: células em
      **vermelho** são o que ainda falta preencher.
- [ ] *(Opcional)* Clique num espécime da lista e use **Foto…** para anexar uma
      imagem dele.

!!! info "📸 Captura de tela pendente — `guia-rapido/coleta-grid.png`"
    Quando a imagem existir em `assets/images/guia-rapido/coleta-grid.png`,
    troque este bloco por:

    `![Coleta com um espécime na lista e o lote gerado no grid](assets/images/guia-rapido/coleta-grid.png)`

## 3. Salve a tabela — ela define a sua pasta de trabalho

- [ ] Clique em **💾** (Salvar) e grave a tabela numa **pasta nova, só sua**
      (por exemplo, `Documentos\HerbFlow\minha_coleta\`).

Essa pasta passa a ser a **pasta de trabalho** do lote: é nela que o HerbFlow
procura as leituras e guarda as fotos.

## 4. Veja como a pasta fica

Ao longo da coleta, a sua pasta de trabalho fica com esta estrutura:

```
minha_coleta/                  ← pasta de trabalho (a que você escolheu)
├── coleta.xlsx                ← a tabela: a planilha base do Módulo espectral
├── readings/                  ← Módulo espectral: leituras do equipamento
└── photos/                    ← Módulo de Imagens: fotos dos espécimes
```

- **A tabela** (`.xlsx` ou `.csv`) é a planilha base: uma linha por leitura, com
  todos os metadados. É a única que existe logo depois de salvar.
- **`readings/`** é onde vão os arquivos que o **equipamento espectral** gera
  durante a coleta. O HerbFlow mostra, logo abaixo do grid, uma faixa com o
  botão **criar a pasta readings/**. Você coloca os arquivos ali do jeito que o
  equipamento os salvou — sem renomear.
- **`photos/`** é cuidada pelo próprio app: ela aparece quando você anexa fotos
  aos espécimes e salva a tabela, e guarda as imagens junto dela.

Tabela, `readings/` e `photos/` formam uma unidade — se você mover ou copiar a
pasta de trabalho inteira para outro computador, tudo vai junto.

!!! info "📸 Captura de tela pendente — `guia-rapido/pasta-de-trabalho.png`"
    Quando a imagem existir em `assets/images/guia-rapido/pasta-de-trabalho.png`,
    troque este bloco por:

    `![Pasta de trabalho aberta no Explorer, com a tabela e as pastas readings e photos](assets/images/guia-rapido/pasta-de-trabalho.png)`

🎉 **Pronto — você iniciou o seu primeiro lote.** A partir daqui é coletar:
usar os espécimes e a tabela como guia, salvar as leituras do equipamento em
`readings/` e, ao final, exportar o artefato com o botão **Exportar…**.

!!! note "Este é um guia básico, de propósito"
    O HerbFlow ainda muda bastante de uma versão para a outra, então este guia
    cobre só o começo. A exportação do artefato e a referência de cada campo
    entram num guia mais completo nas próximas versões.

Algo deu errado, ou ficou confuso? Mande um [feedback](feedback.md) — é
exatamente o que este teste procura.
