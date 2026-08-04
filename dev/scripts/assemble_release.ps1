# Monta o zip de release do herbflow NIR Collection Kit a partir dos DOIS builds já
# prontos (o .xlsm do herbflow-excel e o .exe do pytkinter_iherbspec_parser).
# Este script NÃO builda nenhum dos dois (cada build é um passo manual, feito no
# repo de origem — ver CLAUDE.md de cada um) e NÃO publica nada — só produz o
# zip local em release/. Não builda o guia (removido do pacote, ver CLAUDE.md
# §8.19) -- só gera um atalho HTML apontando pro guia online.
#
# Uso (a partir de qualquer diretório, o script resolve os caminhos sozinho):
#   powershell -File dev/scripts/assemble_release.ps1 -Version "v0.1-teste"

param(
    [Parameter(Mandatory = $true)]
    [string]$Version
)

$ErrorActionPreference = "Stop"

# Este script mora em dev/scripts/ (decisão de 2026-07-20: reorganização de repo,
# ferramentaria de empacotamento/documentação agrupada em dev/ pra não confundir
# quem só quer baixar o release) — dois níveis acima daqui é a raiz do repo.
$RepoRoot   = (Resolve-Path "$PSScriptRoot/../..").Path
$HerbflowWorkbooks = Join-Path $RepoRoot "herbflow-excel/workbooks"
$ParserDist        = Join-Path $RepoRoot "pytkinter_iherbspec_parser/dist"
# decisão de 2026-07-18: os dois datasets de exemplo (um por equipamento
# suportado) entravam no zip -- sample_data/ tem uma subpasta por equipamento
# desde 2026-07-17.
# REVERTIDO em 2026-07-29 (decisão do mantenedor, ver CLAUDE.md §8.20): só o
# InnoSpectra vai no zip POR ENQUANTO -- o FieldSpec fica de fora por ora
# (dataset ainda tem campos placeholder não confirmados, ver
# pytkinter_iherbspec_parser/CLAUDE.md §34.4). Reintroduzir é só descomentar
# a entrada abaixo quando o mantenedor decidir.
# REVERTIDO TAMBÉM o InnoSpectra em 2026-08-04 (mantenedor "quase decidindo"
# tirar o dataset de exemplo do pacote por completo -- ele pode ser baixado
# de outro lugar no guia). Vale só para ESTE build de teste; reativar é só
# descomentar a entrada abaixo. Além disso, o dataset real
# (sample_data/innospectra micronir/metadata.xlsm) está OBSOLETO desde a
# adição do campo obrigatório specimenIdClass (parser CLAUDE.md §53.2) --
# reativar exige um dataset regenerado, não só descomentar.
$SampleDataSets = @(
    # @{ Source = Join-Path $RepoRoot "pytkinter_iherbspec_parser/sample_data/innospectra micronir"
    #    DestName = "innospectra-nir-s-g1"
    #    MetadataFile = "metadata.xlsm" }
    # @{ Source = Join-Path $RepoRoot "pytkinter_iherbspec_parser/sample_data/fieldspec"
    #    DestName = "fieldspec"
    #    MetadataFile = "metadata.xlsx" }
)
# decisão de 2026-07-29 (ver CLAUDE.md §8.19): o guia OFFLINE foi removido do
# pacote -- o guia fica em constante mudança e ficava desatualizado rápido
# em relação ao site online (GitHub Pages), que é sempre a versão mais
# recente. O pacote não builda/copia mais nenhum site MkDocs; carrega só um
# atalho HTML minúsculo (gerado abaixo) apontando pro guia online.
#
# README.md do repositório NÃO entra no zip (decisão de 2026-07-18): é a
# landing page do GitHub, direciona pro download -- estranho pedir pro
# testador abrir um .md local depois de já ter baixado o pacote. Toda a
# introdução/instrução que importa pra quem baixou já está no guia online.
$OnlineGuideUrl = "https://darthgrogu.github.io/herbflow-nir-collection-kit/"

$PackageName = "herbflow-nir-collection-kit-$Version"
$ReleaseRoot = Join-Path $RepoRoot "release"
$PackageDir  = Join-Path $ReleaseRoot $PackageName
$ZipPath     = Join-Path $ReleaseRoot "$PackageName.zip"

# --- 1. Localizar o .xlsm buildado -----------------------------------------
# Nome canônico é herbflow_iHerbSpec.xlsm (saída de build_excel.py). Se não
# existir com esse nome exato, aceita qualquer herbflow_iHerbSpec*.xlsm mais
# recente na pasta workbooks/ (ex.: cópias versionadas manualmente), avisando.
$xlsmCandidate = Join-Path $HerbflowWorkbooks "herbflow_iHerbSpec.xlsm"
if (-not (Test-Path $xlsmCandidate)) {
    $fallback = Get-ChildItem -Path $HerbflowWorkbooks -Filter "herbflow_iHerbSpec*.xlsm" -ErrorAction SilentlyContinue |
        Sort-Object LastWriteTime -Descending | Select-Object -First 1
    if ($null -eq $fallback) {
        Write-Error "Nenhum .xlsm buildado encontrado em $HerbflowWorkbooks. Rode build_excel.py no repo herbflow-excel primeiro."
        exit 1
    }
    Write-Warning "Nome canônico 'herbflow_iHerbSpec.xlsm' não encontrado — usando '$($fallback.Name)' em vez disso."
    $xlsmCandidate = $fallback.FullName
}

# --- 2. Localizar o .exe buildado -------------------------------------------
# Nome canônico é HerbFlow_iHerbSpec_Parser.exe desde 2026-08-03 (renomeado do
# antigo iherbspec_parser.exe -- ver pytkinter_iherbspec_parser/CLAUDE.md §55.3).
$exeCandidate = Join-Path $ParserDist "HerbFlow_iHerbSpec_Parser.exe"
if (-not (Test-Path $exeCandidate)) {
    Write-Error "HerbFlow_iHerbSpec_Parser.exe não encontrado em $ParserDist. Rode o build do PyInstaller no repo pytkinter_iherbspec_parser primeiro (scripts/build_exe.ps1)."
    exit 1
}

# --- 3. Confirmar os dois datasets de exemplo -------------------------------
foreach ($ds in $SampleDataSets) {
    $meta = Join-Path $ds.Source $ds.MetadataFile
    $readings = Join-Path $ds.Source "readings"
    if (-not (Test-Path $meta) -or -not (Test-Path $readings)) {
        Write-Error "Dataset de exemplo incompleto em $($ds.Source) (esperado: $($ds.MetadataFile) + readings/)."
        exit 1
    }
}

# --- 4. Montar a pasta de release -------------------------------------------
if (Test-Path $PackageDir) {
    Remove-Item -Recurse -Force $PackageDir
}
New-Item -ItemType Directory -Force -Path $PackageDir | Out-Null

Copy-Item $xlsmCandidate (Join-Path $PackageDir "herbflow_iHerbSpec.xlsm")
Copy-Item $exeCandidate (Join-Path $PackageDir "HerbFlow_iHerbSpec_Parser.exe")

# Atalho na raiz do pacote apontando pro guia ONLINE (decisão de 2026-07-29,
# ver CLAUDE.md §8.19) -- não builda/embute mais nenhum site MkDocs no zip.
# Redireciona via meta-refresh quando há internet; se aberto offline, mostra
# a URL como texto simples pra copiar depois.
# Array-de-linhas em vez de here-string (@'...'@): este repo usa quebra de
# linha LF (.gitattributes: eol=lf), e o parser de here-string do PowerShell
# 5.1 é frágil com LF puro. Array + -join evita esse problema por completo.
$shortcutHtmlLines = @(
    '<!doctype html>'
    '<html lang="pt-BR">'
    '<head>'
    '<meta charset="utf-8" />'
    "<meta http-equiv=`"refresh`" content=`"0; url=$OnlineGuideUrl`" />"
    '<title>Guia Completo (Online) - herbflow NIR Collection Kit</title>'
    '</head>'
    '<body>'
    "<p>Abrindo o guia completo online... Se nada acontecer (ou se voce estiver offline agora), acesse: <a href=`"$OnlineGuideUrl`">$OnlineGuideUrl</a></p>"
    '</body>'
    '</html>'
)
# [System.IO.File]::WriteAllText em vez de Set-Content -Encoding utf8: no
# Windows PowerShell 5.1, "-Encoding utf8" sempre grava um BOM -- inofensivo
# pra maioria dos navegadores, mas evitavel; UTF8Encoding($false) garante
# nenhum BOM no .html gerado.
# Nome "Guia Completo" (2026-08-04, renomeado de "Guia de Uso"): distingue do
# guia rapido/PDF de primeiro uso cogitado para entrar no pacote futuramente
# (ainda nao implementado) -- o guia online é a documentação detalhada, não o
# onboarding rápido.
$shortcutPath = Join-Path $PackageDir "Guia Completo (Online).html"
[System.IO.File]::WriteAllText($shortcutPath, ($shortcutHtmlLines -join "`n"), (New-Object System.Text.UTF8Encoding $false))

foreach ($ds in $SampleDataSets) {
    $destDir = Join-Path $PackageDir "dataset_exemplo/$($ds.DestName)"
    New-Item -ItemType Directory -Force -Path $destDir | Out-Null
    Copy-Item (Join-Path $ds.Source $ds.MetadataFile) (Join-Path $destDir $ds.MetadataFile)
    Copy-Item -Recurse (Join-Path $ds.Source "readings") (Join-Path $destDir "readings")
}

# --- 5. Compactar ------------------------------------------------------------
if (Test-Path $ZipPath) {
    Remove-Item -Force $ZipPath
}
Compress-Archive -Path "$PackageDir/*" -DestinationPath $ZipPath

Write-Host "Release pronta: $ZipPath"
