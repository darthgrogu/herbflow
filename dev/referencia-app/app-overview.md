# HerbFlow — visão geral do app (fonte de referência para o guia)

> **O que é este arquivo**: um resumo curado do que o aplicativo `HerbFlow.exe`
> faz HOJE, extraído em 2026-09-21 do `CLAUDE.md` do repo de origem
> (`pytkinter_iherbspec_parser`, hoje pasta-irmã deste repo, fora desta
> árvore — ver `CLAUDE.md` §1/§3/§10). Existe porque aquele repo é privado e
> pode não estar acessível pra quem for reescrever o guia (`dev/mkdocs/docs/`)
> — mesmo padrão já usado antes: quando o `herbflow-excel` foi arquivado,
> suas descrições de campo em 3 idiomas foram resgatadas para
> `pytkinter_iherbspec_parser/docs/referencia/descricoes-campos-i18n.json`
> (NAQUELE repo, não neste — ver `pytkinter_iherbspec_parser/CLAUDE.md` §86.1),
> pelo mesmo motivo: capturar o que importa antes do repo de origem ficar
> inacessível.
>
> **Isto NÃO é a fonte de verdade** — é um resumo, ponto-no-tempo, escrito por
> um agente com acesso aos dois repos. Se você tiver acesso ao
> `pytkinter_iherbspec_parser/CLAUDE.md` de verdade, prefira ele (é extenso,
> ~800KB, cada decisão datada e justificada). Este arquivo não é publicado no
> site (fica fora de `dev/mkdocs/docs/`, não passa pelo `nav:` do MkDocs) —
> é só material de apoio pra quem escreve.

## O aplicativo

**HerbFlow** — um único aplicativo desktop Windows (`.exe` via PyInstaller),
janela com o título **"HerbFlow - iHerbSpec Parser"**. É um `ttk.Notebook`
(Tkinter) com **duas abas**: **Coleta** e **Conversão**. As duas compartilham
o mesmo console de log, na parte inferior da janela.

Até a v0.2.x existiam DOIS programas separados: uma planilha Excel/VBA
(`herbflow-excel`) para registrar metadados, e este parser Python, que só
convertia uma planilha já pronta. **Isso mudou na v0.3** (2026-08-25): o
motor de expansão de lote inteiro foi portado do VBA para dentro deste app
(`src/herbflow_collect/`, código puro sem UI, mesmo princípio de
`src/iherbspec_parser/`) — a aba Coleta faz hoje tudo que a planilha fazia.
**A planilha Excel foi descontinuada** (decisão definitiva do mantenedor,
não um congelamento temporário) — não é mais parte do fluxo, não deve ser
mencionada no guia como se ainda existisse.

## Aba Coleta

Registra os metadados da coleta (o que a planilha Excel fazia) e monta a
tabela que a aba Conversão consome depois. Peças principais:

- **Configuração de sessão/instrumento** — diálogo com os dados que valem
  para o lote inteiro (sessionId, operador, instrumento, defaults de campo).
- **Cadastro de espécimes** — pensado para o fluxo real de bancada: leitor de
  código de barras, um espécime de cada vez (não é importação em massa de
  arquivo). Lista em formato de cartões, com edição depois de cadastrado.
- **Grid de dados** (`tksheet`) — os ~44 campos do protocolo + campos
  próprios, edição tipo planilha: pintura de linha por cor, preenchimento
  rápido por célula, colunas arrastáveis/ocultáveis, dropdowns de enum.
  Testado com lotes reais de até 10 mil linhas.
- **Gerar Lote** — expande a "receita" do lote nas linhas finais (o mesmo
  motor de defaults + indexador + gerador de `filename_prefix` que a
  planilha VBA tinha, portado 1:1, com barra de progresso). Pode gerar em
  modo **rascunho** (sem Session ID ainda) para revisar antes de atribuir a
  sessão de verdade.
- **Painel de Flags** — seletor visual, por categoria, dos códigos de
  `measurementFlags` do protocolo.
- **Foto do espécime + marcação do ponto de leitura** (recurso maduro desde
  2026-09-04, refinado em ~18 rodadas até 2026-09-17 — não é mais promessa
  futura, é recurso real e testado):
  - Uma **foto por espécime** (compartilhada por todas as leituras dele); um
    **marcador (x, y em pixel)** por **leitura**, indicando onde na foto
    aquele ponto foi medido. Suporta **frente/verso** (`markerFace`).
  - Painel com zoom/pan; clique marca, arrastar navega.
  - As fotos ficam numa pasta `photos/`, **ao lado do arquivo da tabela**
    (mesma lógica de portabilidade da pasta `readings/` do conversor) — a
    unidade de trabalho é "tabela + `readings/` + `photos/`" viajando junto.
  - Arquitetura deliberada: **a tabela é sempre a fonte da verdade** — não
    existe mais nenhum índice/catálogo separado por trás (um JSON de índice
    foi tentado e removido, §98 do CLAUDE.md de origem, por divergir da
    tabela em cenários reais).
  - Mesmo conceito de coordenada de um app mobile (Android) irmão, em
    desenvolvimento à parte — para os dois poderem trocar dado sem
    conversão de referencial no futuro. O app mobile **não faz parte** deste
    `.exe` desktop.
- **Exportação**: um arquivo `<nome>.herbflow.json` (config + receita do
  lote) + a tabela em CSV/XLSX. É essa tabela (CSV/XLSX) que a aba Conversão
  lê depois — validada sem NENHUMA linha rejeitada, zero mudança de código
  do lado do conversor precisou ser feita para aceitar o que a Coleta gera.
- Também importa uma planilha `.xlsm` antiga (só leitura, caminho de
  compatibilidade para quem ainda tem dado gerado no formato anterior).

## Aba Conversão

É o parser original, essencialmente inalterado em conceito pela v0.3: recebe
uma pasta com a tabela de metadados + uma subpasta `readings/` (arquivos do
equipamento) e produz o artefato estruturado no protocolo de referência
(hoje, **iHerbSpec v1.2.1**) — duas camadas (bruta preservada + limpa
unificada), mais um relatório único `RELATORIO.html` com inventário, avisos
e gráficos exploratórios (visão geral por espécie/equipamento, deriva
temporal, exportável em PDF).

## Terminologia a usar no guia (e o que evitar)

- **HerbFlow** é o nome do app — não "o parser" sozinho, não "a planilha".
- As duas abas chamam-se **Coleta** e **Conversão** — não "planilha" e
  "parser" como coisas separadas.
- **Nunca mais** descrever o fluxo como "duas ferramentas independentes,
  propositalmente não integradas" — isso descreve a v0.2.x, que não existe
  mais. É um único app.
- Arquivo do pacote: **`HerbFlow.exe`** (nome de empacotamento — ver
  `CLAUDE.md` deste repo §10.3/mais recente; o nome de build de origem pode
  divergir até o mantenedor ajustar `build_exe.ps1` no repo de origem).
- Protocolo de referência continua **iHerbSpec v1.2.1** — o app não depende
  dele exclusivamente (narrativa "herbflow é o fluxo, iHerbSpec é a base de
  hoje", já estabelecida no guia, `CLAUDE.md` §8.6-b — isso não mudou).

## O que NÃO existe mais (cuidado ao herdar texto antigo do guia)

- Planilha Excel/VBA (`herbflow_iHerbSpec.xlsm`) como artefato do pacote —
  descontinuada, não é mais gerada nem distribuída.
- Menu/formulários do Excel ("menu iHerbSpec", `frmConfig`, `frmSpecimen`
  etc.) como interface do usuário — viraram diálogos Tkinter na aba Coleta.
- Aviso de desbloqueio de macro do Windows ("Mark of the Web" em `.xlsm`) —
  não se aplica mais a nada que o pacote distribui.
- Dataset de exemplo em formato de planilha `.xlsm`/`.xlsx` — mesmo que um
  dataset de exemplo volte a ser oferecido um dia, o formato de entrada da
  Coleta não é mais esse.

## Onde aprofundar (só se você tiver acesso ao repo de origem)

`pytkinter_iherbspec_parser/CLAUDE.md`, seções:

- **§57** — decisão e arquitetura da v0.3 (motor de coleta sai do Excel/VBA
  e vira parte do app); tabela de por-que de cada escolha técnica.
- **§58–§91** — evolução da aba Coleta (grid, flags, importação, i18n em
  andamento).
- **§92–§109** — foto do espécime + marcação do ponto de leitura, do
  protótipo à arquitetura atual ("a tabela é a fonte da verdade").
- **§85–§86** — consolidação da v0.3 (versão 0.3.0), tentativa de unificar
  os dois repos e por que foi revertida.

## Proveniência

Escrito em 2026-09-21 por uma sessão do Claude Code rodando localmente na
máquina do mantenedor, com os dois repos (`collection_package_mvp1.0` e
`pytkinter_iherbspec_parser`) visíveis lado a lado no disco — não presumido,
conferido linha a linha no `CLAUDE.md` de origem antes de escrever cada
afirmação acima. Pode ficar desatualizado se o app continuar evoluindo depois
desta data — confira o repo de origem quando possível.
