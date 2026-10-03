# Problemas conhecidos / feedback

Isso é esperado numa versão de teste — não desanime. Se algo der errado,
anote (ou tire print de):

- O que você estava tentando fazer.
- O que apareceu na tela (mensagem de erro, comportamento inesperado).
- O **registro do aplicativo**, se possível: o arquivo
  `%APPDATA%\HerbFlow\logs\herbflow.log` (cole esse caminho na barra do
  Explorer para abrir a pasta). Quando o app encontra um erro inesperado, ele
  continua aberto, **mantém as suas alterações na tela** e grava ali os
  detalhes — é o que mais ajuda a entender o que houve. Na janela Exportar, o
  link **Ver detalhes técnicos** abre o mesmo arquivo.
- Se o problema foi numa exportação, o relatório que ela produz
  (`RELATORIO.html` ou `RELATORIO_REJEICAO.md`, dentro da pasta de saída — ver
  [O artefato de saída](exportar/artefato-de-saida.md)) também traz boa parte
  do diagnóstico.

!!! tip "Perdeu alterações?"
    Antes de reportar, reabra o HerbFlow: se ele tiver uma cópia de recuperação,
    oferece **recuperar as alterações não salvas** logo na abertura. Ver
    [Definições](coleta/definicoes.md#recuperacao-de-alteracoes).

Mande para quem te enviou este pacote, ou abra uma
[Issue](https://github.com/darthgrogu/herbflow-nir-collection-kit/issues)
no repositório no GitHub. Seu teste é o que torna a próxima versão melhor.
