# Pasta de imagens (capturas de tela)

> **Nota (2026-09-21)**: os nomes de subpasta abaixo (`planilha/`, `coleta/`,
> `parser/`, `saida/`) ainda refletem a estrutura de nav da v0.2.x. Se/quando
> o nav for reorganizado em torno das duas abas do app (Coleta/Conversão —
> discussão em andamento), revisar esta lista junto.

Convenção: uma subpasta por seção de topo do guia, espelhando as pastas de
`docs/` — a subpasta pode não existir ainda no git (pastas vazias não são
versionadas), crie-a ao salvar a primeira imagem daquela seção.

```
assets/images/
├── planilha/
│   └── menu_planilha_suplementos.png
├── coleta/
├── parser/
└── saida/
```

## Imagem que já existe: referência normal

```markdown
![Menu iHerbSpec na aba Suplementos do Excel](../assets/images/planilha/menu_planilha_suplementos.png)
```

Ajuste o `../` conforme a profundidade da página (`docs/planilha/*.md` usa
`../assets/…`; `docs/*.md` direto usa `assets/…`, sem subir nível).
**Escreva o alt text de verdade** — é o que aparece se a imagem não carregar
e o que um leitor de tela lê em voz alta.

## Imagem que AINDA NÃO existe: placeholder, não link quebrado

> ⚠️ **Importante, descoberto em 2026-09-21**: um link de imagem pra um
> arquivo que não existe faz `mkdocs build --strict` **FALHAR** (não é só um
> aviso do `mkdocs serve` como o texto antigo desta página dizia — sob
> `--strict` vira erro: `Aborted with N warnings in strict mode!`). Como este
> repo usa `--strict` pra verificar cada build, **nunca** deixe um `![]()`
> apontando pra um arquivo que ainda não existe no disco.

Em vez disso, use este bloco (compila limpo, e já documenta exatamente o que
falta e onde):

```markdown
!!! info "📸 Captura de tela pendente — `coleta/cadastro-especime.png`"
    Quando a imagem existir em `assets/images/coleta/cadastro-especime.png`,
    troque este bloco por:

    `![Cadastro de um novo espécime na aba Coleta](../assets/images/coleta/cadastro-especime.png)`
```

Sempre inclua, no próprio bloco: o **caminho exato** do arquivo esperado e o
**alt text já pronto** — quem for salvar o screenshot só copia a linha final
e apaga o admonition, sem ter que inventar nome ou descrição na hora.

Este `README.md` não entra na navegação do site (não está listado em `nav:`
no `mkdocs.yml`) — existe só para documentar a convenção.
