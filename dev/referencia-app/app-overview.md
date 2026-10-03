# HerbFlow — visão geral do app (fonte de referência para o guia)

> **O que é este arquivo**: um resumo curado do que o aplicativo `HerbFlow.exe`
> faz HOJE, extraído em **2026-10-03** do `CLAUDE.md` do repo de origem
> (`pytkinter_iherbspec_parser`, pasta-irmã deste repo, fora desta árvore — ver
> `CLAUDE.md` §1/§3/§10) e conferido contra o código (rótulos de interface,
> dicionário de campos, constantes). Existe porque aquele repo é privado e pode
> não estar acessível pra quem for reescrever o guia (`dev/mkdocs/docs/`).
>
> **Isto NÃO é a fonte de verdade** — é um resumo, ponto-no-tempo. Se tiver
> acesso ao `pytkinter_iherbspec_parser/CLAUDE.md` (extenso, cada decisão
> datada), prefira ele. Este arquivo não é publicado no site (fica fora de
> `dev/mkdocs/docs/`) — é só material de apoio pra quem escreve.
>
> **Histórico**: a versão anterior deste arquivo (2026-09-21) descrevia o app
> como duas abas, Coleta e Conversão. Isso ficou **obsoleto em 2026-09-28**
> (§122 do parser). O guia foi reescrito em 2026-10-03 (ver `CLAUDE.md` §17).
> **Sempre que o parser avançar, ressincronize este arquivo ANTES de editar o
> guia** — foi exatamente esse atraso que deixou o guia descrevendo uma aba que
> não existia mais.

## Estado da versão

- Versão `0.3.0`, branch `lancamento-v0.3` do parser (sem tag `v0.3.0` ainda, sem
  remoto; o plano do parser: teste local → juntar ao `main` → publicar a release
  no repo de distribuição → atualizar o guia). `HerbFlow.exe` buildado em
  2026-10-02, ~52 MB, a partir do `.venv` do projeto (§130).
- A v0.4 (app centrado no espécime, três bases de dados, dicionário editável,
  **API do herbário INPA**) é visão registrada (§118/§120/§121), **não** faz
  parte da v0.3 e **não deve vazar** para o guia como se existisse.

## A janela

Título "HerbFlow". **A Coleta ocupa a janela inteira** — não existem mais as
abas "1. Coleta"/"2. Conversão" (§122). Não há console (as mensagens vão para
`%APPDATA%\HerbFlow\logs\herbflow.log`, que gira em `.log.1` acima de 1 MB; o
link "Ver detalhes técnicos" da janela Exportar o abre; há também `crash.log`).

- **Barra de ações**: Abrir tabela, 💾 Salvar, **Salvar como…**, Importar dados
  (planilhas antigas/terceiros), Fechar tabela, Limpar tabela, Inserir linha(s),
  engrenagem **Configurar**, e à direita **Exportar…** (destaque).
- **Configurar** (diálogo): abas *Sessão / Instrumento*, *Padrões*, *Estrutura da
  Sessão* (a "receita" do lote), *Campos do grid* e *Definições Gerais*.
- **Painéis recolhíveis**: à esquerda "Gerar lote" (cadastro de espécimes + botão
  Gerar lote…); à direita "Espécime" (foto + marcação + preenchimento rápido).
- **Faixa da pasta de trabalho** (abaixo da barra do grid) e **barra de status**
  (sessões/espécimes/leituras/fotos/erros/avisos; clicar em erros/avisos vai ao
  próximo problema).
- **Lateral de ícones** (Espectral / Imagens) **só existe se a seção Imagens
  estiver ligada** — por padrão vem **desligada** (§129); Espectral é sempre ativa.
- Idiomas **pt / en / es** (Definições Gerais; vale ao reabrir a tela; a janela
  Exportar também é traduzida). Mensagens de progresso do conversor e o log
  ficam em português de propósito.

## Coleta

- **Cadastro de espécimes**: um de cada vez, leitor de código de barras; campos
  Cód. Herbário, **Família**, **Gênero**, Nome científico, Qualificador,
  Determinador, Data. Cartões com miniatura; edição depois de cadastrado.
  Checkbox "Buscar na API do herbário INPA" existe mas **não tem efeito** ainda.
- **Grid** (tksheet): edição tipo planilha, pintura de linha, preenchimento
  rápido, colunas arrastáveis/ocultáveis, dica de campo no cabeçalho, 10 mil
  linhas testadas.
- **Validação** (§126): regras num **dicionário central** (`herbflow_fields`);
  erro = vermelho (impede exportar), aviso = âmbar; o **número da linha** também
  é colorido; "Destacar problemas no grid"; clicar em "N erro(s)" navega. "Sem
  arquivo" NÃO é erro de validação.
- **Pasta de trabalho** (§127): a pasta onde a tabela foi salva; contém
  `readings/` e `photos/`. Varredura a cada ~3 s (checkbox "automático", botão ↻),
  casando `filename_prefix` com os arquivos pela MESMA regra da exportação.
  Colunas calculadas **📄 Arquivos / 📄 Situação** (verde OK, âmbar sem `_r`, cinza
  sem arquivo, laranja sem principal, roxo repetida) — nunca entram na tabela
  nem na exportação; checkbox "colunas no grid" as esconde.
- **Salvar**: CSV ou XLSX, gravação atômica (+ `.bak` da configuração). **Salvar
  como…** em outra pasta muda a pasta de trabalho, leva as fotos e *oferece*
  copiar as leituras. Reabre a última tabela sozinho; faixa amarela explica o
  motivo se não reabrir (arquivo sumiu, pasta temporária/.zip, em uso, ilegível).
- **Recuperação** (§134): cópia a cada minuto das alterações não salvas, ligada
  por padrão; oferecida na abertura após fechamento inesperado.
- **Lista para o equipamento** (§132): opcional (desligada), grava
  `<tabela>_equipment.csv` com coluna `Sample ID` = `filename_prefix`. **Ainda
  não validada no software real** (ISC MetaScan) na data de §132.
- **Equipamentos**: InnoSpectra (agora também ISC MetaScan 2.x, onde o `_r`
  vem ANTES do carimbo — §131) e ASD FieldSpec.
- Campos: 50 em `EXPORT_COLUMN_ORDER`; entidades `specimen`/`reading`/`session`/
  `image_link`. Novos desde 09-21: `family`, `genus`, `markerFace`, `photoFile`.
- Importa `.xlsm` antigo (só leitura) e dados de terceiros por mapeamento de colunas.

## Foto e marcadores (§92–§114)

Uma foto por espécime; um marcador (x, y) por leitura + `markerFace`
(frente/verso). Alfinete **desenhado por código** (sem `pointer.png`), cor/forma
por `targetClass`; modos: Alfinete / Alfinete + etiqueta (padrão) / Só etiqueta /
**Alvo (exportação)** / Ocultar; Legenda; mouse-over "levanta" o alfinete. Fotos
vão para um armazém provisório e, ao salvar, para `photos/` ao lado da tabela.
Na exportação, `photos/annotated/` (checkbox, ligado) recebe cópias na MESMA grade
de pixels, com **alvo de janela transparente** (centro = ponto) + etiqueta; o anel
codifica classe + face + índice (16 setores + CRC), legível sem cor.
**A LEITURA/detecção dos alvos NÃO está no app** — vive em
`examples/marker_detection/` (exemplo, usa OpenCV, fora do `.exe`; §119).

## Exportar… (§122, §124, §125, §128)

Janela de **tela única**: Origem (tabela da Coleta | planilha de fora, formato
antigo), Destino (pasta — iHerbSpec; "Herbário INPA · em breve" desabilitado),
Salvar em, Nome, Incluir (limpo, fotos no bruto/no limpo, fotos anotadas),
Organizar (**por sessão** `sessions/<sessionId>/` | **por taxonomia**
`taxonomy/<família>/<gênero>/<espécie>/`, com coluna `folderpath` no
`metadata.xlsx`), Mais opções (equipamento). **Conferência automática** ao abrir:
pendências ✖ (impedem: linhas incompletas, pasta de leituras ausente, leitura sem
arquivo / sem principal / repetida / arquivo sobrando) e ⚠ (avisam: sem `_r`, tipo
desconhecido, sem família/gênero). Etapas "i de 8" com barra; resultado com
Abrir pasta / Abrir relatório; rejeição mostra motivos. Conflito com exportação
anterior pede confirmação (apaga). Saída: `artefato_iherbspec_rawfiles/`,
`artefato_iherbspec_cleaned/` (opcional), `RELATORIO.html` ou
`RELATORIO_REJEICAO.md`, dentro de `iherbspec_dataset_output/` (ou o nome dado).

## Terminologia a usar no guia (e o que evitar)

- **HerbFlow** = o app. **Coleta** = a janela principal. **Exportar…** = o botão /
  a janela. **Artefato** = a saída.
- **Nunca mais** "aba Conversão", "3 passos sequenciais", "console", "Gerar
  artefatos", "duas ferramentas independentes", "planilha".
- O protocolo (iHerbSpec v1.2.1) é **aplicado na exportação**, não na coleta.

## O que NÃO existe (cuidado ao herdar texto antigo)

Planilha Excel/VBA e o aviso de macro; a aba Conversão e o console; `.herbflow.json`
ao lado da tabela (só existe a configuração global em `%APPDATA%`); datasets de
exemplo no pacote; leitura de alvos dentro do app; API do INPA; várias fotos por
espécime; anotação de outros elementos na imagem; dicionário editável.

## Onde aprofundar (só se tiver acesso ao repo de origem)

`pytkinter_iherbspec_parser/CLAUDE.md`: **§110–§119** (marcadores próprios e alvo),
**§120–§122** (seções, visão de produto, janela Exportar), **§123/§133/§134**
(segurança do trabalho), **§124–§125** (Exportar em tela única, taxonomia),
**§126–§127** (regras centrais, pasta de trabalho), **§128–§132** (fechamento da
v0.3, build, MetaScan, lista do equipamento).
