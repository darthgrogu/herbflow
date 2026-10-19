# O artefato de saída

Depois da [exportação](index.md), o HerbFlow produz o **artefato de saída** — o
resultado final de todo o fluxo, pronto para arquivar ou compartilhar.

## Duas coisas que não devem se confundir

- **Coleta** — o que você reuniu na Coleta + os arquivos de leitura que o
  equipamento gerou na pasta `readings/`. É informação **bruta**, cada arquivo
  ainda no formato e na convenção de nome do próprio equipamento — ver [Pasta
  de trabalho e leituras](../coleta/pasta-de-trabalho.md).
- **Artefato final** — o resultado da exportação sobre essa coleta: os mesmos
  dados, reorganizados na gramática de um **protocolo** — hoje, o **iHerbSpec
  v1.2.1**. É essa saída reorganizada que representa o resultado "oficial" do
  fluxo — o que se arquiva, compartilha ou usa como referência.

## Estrutura de pastas

![Estrutura de pastas de entrada e dos dois artefatos de saída](../assets/diagrams/diagrama-saida.svg)

A exportação produz, dentro da pasta escolhida, uma subpasta
(`iherbspec_dataset_output/`, ou o nome que você definir no campo **Nome**),
contendo:

- **`artefato_iherbspec_rawfiles/`** — pasta com os arquivos de leitura
  originais do equipamento, **sem nenhuma alteração de conteúdo**, só
  renomeados para seguir a convenção de nomes do protocolo. Serve como cópia de
  segurança fiel ao que o equipamento realmente gravou.
- **`artefato_iherbspec_cleaned/`** (opcional — só se **Artefato limpo** estiver
  marcado) — pasta com uma leitura unificada por arquivo (comprimento de onda +
  absorbância/reflectância, sem o cabeçalho específico do fabricante), mais uma
  única tabela de metadados (`metadata.xlsx`) cobrindo todas as sessões do lote.
  É a forma pronta para análise.
- **`photos/`** — dentro de cada uma das duas pastas acima (conforme as caixas
  **Fotos no bruto** / **Fotos no limpo**): as fotos dos espécimes e, em
  `photos/annotated/`, as **cópias anotadas** com os pontos marcados (ver
  [Imagens anotadas](../coleta/imagens-anotadas.md)).
- **`RELATORIO.html`** (lote aceito) ou **`RELATORIO_REJEICAO.md`** (lote
  rejeitado) — soltos ao lado das pastas acima, nunca dentro delas.

Os artefatos são **pastas simples**, não `.zip` — para você poder abrir e
conferir o resultado direto, sem extrair nada.

!!! info "O formato de saída segue o protocolo de referência"
    Os nomes de arquivo e a estrutura do artefato seguem hoje o **iHerbSpec**,
    o protocolo de referência desta fase. É a exportação que define esse formato
    — outros protocolos (com outros campos ou outra convenção de nomes) podem ser
    adaptados a ele, o que será ampliado nas próximas versões.

## Como as leituras são organizadas

Na janela Exportar, a linha **Organizar** escolhe como as leituras ficam dentro
das duas pastas de artefato (igual nas duas camadas). A pasta de cima é sempre
**`readings/`**; o que muda é a organização dentro dela:

| Opção | Onde ficam as leituras |
|---|---|
| **Por sessão** | `readings/<sessionId>/` |
| **Por taxonomia** | `readings/<família>/<gênero>/<espécie>/` |

No modo **taxonomia**:

- as leituras de **referência** (branco/preto/calibração), que não têm espécime,
  ficam em `readings/_references/<sessionId>/`;
- se faltar família, gênero ou nome científico, a leitura vai para as pastas
  `_no_family`, `_no_genus` ou `_no_species` (e a exportação avisa);
- o `metadata.xlsx` ganha a coluna **`folderpath`**, que diz a pasta de cada
  leitura — já que ela não sai mais do `sessionId`. No modo sessão essa coluna
  não existe.

## Relatório de sucesso (`RELATORIO.html`)

Quando o lote é **aceito**, a exportação escreve um único `RELATORIO.html`, ao
lado das duas pastas de artefato — um documento autocontido (abre direto no
navegador, sem precisar de internet), organizado em **3 páginas**:

1. **Sobre este artefato** — a página inicial. Explica o que cada parte do
   artefato significa (inclusive a organização por sessão ou taxonomia que você
   escolheu) e traz dois cartões que levam às outras duas páginas.
2. **Log de conversão** — o que aconteceu durante o processo: inventário
   ("Resumo"), qualquer ocorrência que vale atenção ("Avisos e Erros") e a
   tabela "Equipamento e faixa espectral". Existe **sempre**, mesmo num lote só
   bruto (sem artefato limpo).
3. **Relatório Espectral** — os gráficos de exploração dos dados. Só existe
   quando há artefato **limpo** no lote — se não houver, essa página nem aparece.

Um **seletor de idioma** (Português / English / Español) no topo troca o texto
da interface em tempo real, sem recarregar a página.

!!! warning "Traduções em rascunho"
    O português é a versão de referência. As versões em inglês e espanhol ainda
    são um rascunho, ainda não revisado.

### "Log de conversão" — o que aconteceu no processo

- **Resumo** — quantas leituras, quantas sessões, faixa espectral coberta.
- **Avisos e Erros** — qualquer ocorrência que não impediu a geração mas vale a
  atenção (ex.: leitura sem arquivo de reflectância, foto que não pôde ser
  anotada, aviso de configuração regional do Windows afetando números decimais).
- **Equipamento e faixa espectral** — uma tabela com a faixa de comprimento de
  onda, passo e número de pontos por modelo de equipamento presente no lote
  (útil principalmente quando o lote mistura mais de um equipamento).

### "Relatório Espectral" — os dados do lote, em gráfico

Visão geral de todas as leituras, por espécie, por espécime, e uma curva de
divergência entre espécies. Duas abas permitem alternar entre absorbância e
reflectância.

!!! info "Os gráficos vêm só do artefato limpo"
    Se você desmarcou **Artefato limpo**, o lote ainda é aceito e o
    `RELATORIO.html` ainda sai, só que **sem a página Relatório Espectral** (não
    há dado espectral processado para plotar).

**Esta página pode ser baixada em PDF** — um botão fixo "Exportar PDF" (usa a
função de impressão do próprio navegador, sem precisar de nenhum programa extra)
gera um PDF só com o conteúdo dela, pronto para compartilhar.

!!! warning "Lote com mais de um equipamento"
    A tabela "Equipamento e faixa espectral" funciona bem com qualquer
    combinação, e as duas pastas de artefato saem corretas para todos os
    equipamentos. Mas os **gráficos do Relatório Espectral** hoje só mostram
    leituras do InnoSpectra — o FieldSpec/ASD usa nomes de coluna diferentes
    internamente, então essas leituras não aparecem nos gráficos, mesmo tendo
    dado espectral real.

## Relatório de rejeição (`RELATORIO_REJEICAO.md`)

Quando o lote **não é aceito**, a exportação escreve `RELATORIO_REJEICAO.md` na
pasta de saída, em vez de qualquer pasta de artefato.

!!! note "Ainda é texto simples (Markdown), não HTML"
    Diferente do relatório de sucesso, o relatório de rejeição ainda é um
    arquivo `.md` simples — sem menu, sem gráficos, sem seletor de idioma. É só
    texto, mas abre em qualquer editor e já traz o essencial: por que o lote foi
    rejeitado.

O relatório lista exatamente os motivos do bloqueio — por exemplo:

- Linha da tabela inválida (campo obrigatório vazio, chave de busca duplicada).
- Arquivo de leitura faltando para alguma linha.
- Arquivo encontrado, mas não reconhecido/não conseguiu ser lido.

Como a janela Exportar já confere tudo **antes** de gerar, é raro chegar até
aqui — mas, se chegar, **qualquer um** desses motivos, mesmo numa única linha,
rejeita o lote inteiro. Corrija o que o relatório apontar e exporte de novo.

## E agora, como uso o resultado?

Para carregar o artefato limpo direto numa tabela única de análise, veja
[Carregando o artefato em Python ou R](carregar-em-python-r.md).
