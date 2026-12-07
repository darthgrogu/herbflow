# Baixe o pacote de teste

O pacote de teste (`.zip`) contém só o aplicativo (`HerbFlow.exe`) — nenhuma
instalação de Python nem de qualquer outra ferramenta é necessária — além de
um atalho para este guia.

1. Baixe o `.zip` pelo botão abaixo (ou veja todas as versões na
   [aba Releases](https://github.com/darthgrogu/herbflow/releases)).
2. Extraia o `.zip` inteiro numa pasta local.
3. Abra `HerbFlow.exe` — ele abre direto na **Coleta**. Vale testar com poucos
   espécimes antes da sua primeira coleta de verdade.

[⬇ Baixar herbflow-desktop-v0.3.0.zip](https://github.com/darthgrogu/herbflow/releases/download/v0.3.0/herbflow-desktop-v0.3.0.zip){ .md-button .md-button--primary }

## O Windows vai avisar que não conhece este programa

Na primeira vez que você abrir o `HerbFlow.exe`, é normal o Windows mostrar
uma tela azul do **Defender SmartScreen** dizendo que "protegeu o seu PC",
aparentemente sem opção de continuar. O caminho é:

**Mais informações** → **Executar assim mesmo**

(O texto exato dos botões varia um pouco entre versões do Windows.)

**Por que isso acontece:** o `HerbFlow.exe` não tem assinatura digital de
código — um certificado pago que o projeto ainda não usa nesta fase de
teste. O Windows não está dizendo que encontrou um vírus; está dizendo que
não reconhece quem publicou o programa. Seu antivírus pode reclamar pelo
mesmo motivo, e pode até mover o arquivo para a quarentena.

!!! tip "O cuidado que vale ter"
    Baixe o pacote **só pelo link desta página** (ou pela aba Releases do
    repositório oficial). Se o arquivo chegou até você por outro caminho —
    um link reencaminhado, um pendrive, um anexo inesperado — não libere no
    SmartScreen: apague e baixe de novo aqui.

## Atualizações

Este guia online é atualizado continuamente; o **aplicativo** segue sua
própria cadência de versões, mais espaçada. A versão que você está usando
aparece no canto direito do rodapé do HerbFlow (por exemplo, `v0.3.0`) —
informe-a sempre que relatar um problema.

Quando sai uma versão nova, o próprio app avisa ao abrir (se houver
internet): o rodapé mostra, em destaque, **⚠ nova versão disponível**, e o
clique traz você para esta página. Para atualizar, baixe o `.zip` novo,
extraia numa pasta e use o `HerbFlow.exe` dele no lugar do antigo. As suas
tabelas e pastas de trabalho não são afetadas. O que mudou em cada versão
está nas [Notas de versão](changelog.md).

!!! tip "Testando e quer dar retorno?"
    Erro, comportamento estranho, sugestão — qualquer coisa. Veja
    [Feedback](feedback.md) para saber o que reunir antes de reportar.
    **Qualquer feedback seu é valioso** para o aprimoramento da ferramenta —
    é exatamente o que este teste está procurando.
