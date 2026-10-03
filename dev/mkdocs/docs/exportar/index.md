# Exportar

**Exportar…** é a ação que fecha o trabalho: o HerbFlow pega a tabela da
[Coleta](../coleta/index.md), as leituras do equipamento e as fotos, confere
tudo e monta o **artefato de saída** (ver [O artefato de saída](artefato-de-saida.md)).
O botão fica à direita da barra de ações, em destaque.

!!! info "O protocolo é do artefato, não da coleta"
    A coleta em si não depende de protocolo nenhum — só de você manter a
    correspondência entre a tabela e as leituras (ver [Pasta de trabalho e
    leituras](../coleta/pasta-de-trabalho.md)). É só na exportação que os dados
    passam a seguir a gramática de um protocolo específico. Hoje esse protocolo
    é o **iHerbSpec v1.2.1**; o aplicativo foi pensado para se adaptar a outros
    no futuro (ver [Dicionário de campos](../coleta/dicionario-de-campos.md)).

## Antes de exportar

A exportação lê a tabela **salva em disco**. Se ela tiver alterações não
salvas (ou nunca tiver sido salva), a janela avisa — "a tabela tem alterações
não salvas" — e oferece **Salvar e conferir**.

Os erros e avisos do dia a dia aparecem no próprio grid, durante a coleta (ver
[Grid, validação e lote](../coleta/grid-e-lote.md)). A exportação confere de
novo, como **última trava**, antes de gerar qualquer coisa.

## A janela, de cima a baixo

Tudo fica à vista numa tela só:

- **Origem** — **Tabela aberta na Coleta** (o padrão), ou **Planilha de fora
  (formato antigo)**, para quem ainda tem dados no formato das planilhas
  anteriores à v0.3.
- **Destino** — **Pasta no computador — protocolo iHerbSpec**. A opção **Herbário
  INPA · em breve** aparece desabilitada: o envio direto ao herbário ainda não
  existe nesta versão.
- **Salvar em** — a pasta do artefato (por padrão, a pasta da tabela). **Nome**
  é opcional e vira o nome da pasta do artefato.
- **Incluir** — **Artefato limpo**, **Fotos no bruto**, **Fotos no limpo** e
  **Fotos com os pontos marcados** (todas ligadas por padrão). Desmarcar o
  artefato limpo pula a limpeza das leituras (mais rápido, mas sem a pasta
  `cleaned` nem os gráficos do relatório).
- **Organizar** — **Por sessão** (o padrão do iHerbSpec: `sessions/<sessionId>/`)
  ou **Por taxonomia** (família › gênero › espécie). Ver
  [O artefato de saída](artefato-de-saida.md#como-as-leituras-sao-organizadas).
- **Mais opções** — **Equipamento**. O padrão é *Detectar automaticamente*; só
  mude se o equipamento não for reconhecido.

## A conferência automática

Ao abrir a janela (e sempre que você troca a origem), o HerbFlow **confere sozinho**
a tabela e a pasta `readings/`. O resultado aparece numa caixa no meio da janela:

- uma linha de estado — **✔ Pronto para exportar** ou **✖ N pendências impedem a
  exportação**;
- um resumo: leituras · espécimes · sessões · **arquivos do equipamento: X de N**;
- a **pasta das leituras** (a `readings/` da pasta de trabalho). Se ela não
  existe, a janela oferece **Criar a pasta readings/**;
- o ícone **↻** para conferir de novo, depois de corrigir algo.

### Pendências

Cada pendência é uma linha compacta: ícone de severidade, título e uma dica de
uma linha. **Clique no título** (▸) para abrir a explicação e a lista dos itens;
os ícones à direita levam ao problema — a **tabela** mostra as linhas no grid e a
**pasta** abre a pasta das leituras.

| Severidade | Exemplos |
|---|---|
| **✖ Impede** a exportação | linhas com preenchimento incompleto · pasta das leituras não encontrada · leitura sem arquivo do equipamento · leitura sem o arquivo principal · leitura repetida na pasta · arquivo na pasta sem linha na tabela |
| **⚠ Só avisa** | leitura sem reflectância (`_r`) — fica sem ela no artefato · arquivo de tipo desconhecido (será ignorado) · leitura de espécime sem família/gênero/nome (na organização por taxonomia) |

!!! note "Uma regra rígida"
    **Qualquer** pendência que impeça a exportação, mesmo numa única linha,
    bloqueia o lote inteiro — não existe "gerar o que der certo e avisar sobre o
    resto". Corrija o que a conferência apontar e confira de novo.

## Exportando

Com tudo certo, o botão **Exportar** fica verde. Se já existir uma exportação
anterior na pasta, o app avisa que **continuar apaga aqueles arquivos** antes de
gerar os novos, e pede confirmação.

Durante a geração, a caixa mostra **"Etapa i de 8 · nome da etapa"** e uma barra
de progresso total. Ao terminar, ela mostra o resultado:

- **✔ Artefato gerado** — com os botões **Abrir pasta** e **Abrir relatório**;
- **✖ O lote não foi aceito — nenhum artefato foi gerado** — e os motivos. Nesse
  caso o app escreve o relatório de rejeição (ver [O artefato de saída](artefato-de-saida.md#relatorio-de-rejeicao-relatorio_rejeicaomd)).

No rodapé, **Ver detalhes técnicos** abre o registro do aplicativo
(`herbflow.log`), com o passo a passo da conferência e da geração — útil para
enviar junto com um relato de problema.

!!! tip "O console não existe mais"
    As versões anteriores tinham um console de texto na aba Conversão. Ele foi
    removido: o que importa aparece na janela, e o resto vai para o registro em
    disco.

Nesta seção:

- [O artefato de saída](artefato-de-saida.md) — o que a exportação produz: as
  pastas, a organização por sessão ou taxonomia e os relatórios.
- [Carregando o artefato em Python ou R](carregar-em-python-r.md) — dois scripts
  prontos para ler o resultado.
