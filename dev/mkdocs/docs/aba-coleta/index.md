# Aba Coleta — visão geral

A aba **Coleta** é onde você registra os **metadados** de cada espécime e
monta a tabela que vai guiar a coleta — sessão, instrumento, espécimes,
tecidos, e (se quiser) uma foto com o ponto de leitura marcado. (Os dados
espectrais em si — as leituras — vêm do equipamento, ver [Aba
Conversão](../aba-conversao/index.md).)

!!! info "Não precisa mais de planilha separada"
    Até a v0.2, essa parte do trabalho era feita numa planilha Excel à parte
    (`herbflow_iHerbSpec.xlsm`). A partir da v0.3, a aba Coleta faz tudo
    isso dentro do próprio `HerbFlow.exe` — sem instalar Excel, sem
    desbloquear macro, sem arquivo separado para carregar depois.

Nesta seção:

- [Sessão e cadastro de espécimes](sessao-e-especimes.md) — os dados que
  valem para o lote inteiro, e como adicionar cada espécime.
- [Grid e geração do lote](grid-e-lote.md) — a tabela de leituras esperadas,
  os avisos/flags de cada linha, e como gerar/exportar o lote.
- [Foto e marcação do ponto de leitura](foto-e-marcacao.md) — associe uma
  foto ao espécime e marque exatamente onde cada leitura foi feita.
- [Dicionário de campos](dicionario-de-campos.md) — todos os campos da
  tabela, com descrição, tipo e protocolo de origem.

Quando a tabela estiver pronta, exporte-a — é esse arquivo que a [aba
Conversão](../aba-conversao/index.md) vai ler depois, junto com as leituras
do equipamento.
