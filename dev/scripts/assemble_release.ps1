# Monta o zip de release do herbflow a partir do build já
# pronto do app (pytkinter_iherbspec_parser/dist/*.exe). Este script NÃO builda
# o app (isso é passo manual, feito no repo de origem — ver CLAUDE.md de lá)
# e NÃO publica nada — só produz o zip local em release/. Não builda o guia
# (removido do pacote, ver CLAUDE.md §8.19). O zip leva só o .exe: o "?" no
# rodapé do app abre o guia online.
#
# Uso (a partir de qualquer diretório, o script resolve os caminhos sozinho):
#   powershell -File dev/scripts/assemble_release.ps1 -Version "v0.3.0"

param(
    [Parameter(Mandatory = $true)]
    [string]$Version
)

$ErrorActionPreference = "Stop"

# Este script mora em dev/scripts/ (decisão de 2026-07-20: reorganização de repo,
# ferramentaria de empacotamento/documentação agrupada em dev/ pra não confundir
# quem só quer baixar o release) — dois níveis acima daqui é a raiz do repo.
$RepoRoot   = (Resolve-Path "$PSScriptRoot/../..").Path
# pytkinter_iherbspec_parser DEIXOU de morar dentro deste repo em 2026-09-03
# (tentativa de unificação revertida no mesmo dia -- ver CLAUDE.md §10) --
# agora é pasta-IRMÃ deste repo, um nível acima na árvore de projetos, não
# mais um subdiretório daqui. herbflow-excel foi DESCONTINUADO na mesma
# rodada (planilha extinta; a antiga aba de coleta virou parte do próprio
# app Python) -- o pacote não inclui mais nenhum .xlsm.
$ProjectsRoot = Split-Path $RepoRoot -Parent
$ParserDist   = Join-Path $ProjectsRoot "pytkinter_iherbspec_parser/dist"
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
# Caminhos abaixo atualizados em 2026-09-15 pra usar $ProjectsRoot (pasta-irmã,
# ver comentário de $ParserDist acima) em vez de $RepoRoot -- estavam
# apontando pro lugar errado desde a mudança de 2026-09-03, mas como estas
# entradas já estavam comentadas, ninguém tinha notado ainda.
$SampleDataSets = @(
    # @{ Source = Join-Path $ProjectsRoot "pytkinter_iherbspec_parser/sample_data/innospectra micronir"
    #    DestName = "innospectra-nir-s-g1"
    #    MetadataFile = "metadata.xlsm" }
    # @{ Source = Join-Path $ProjectsRoot "pytkinter_iherbspec_parser/sample_data/fieldspec"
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

$PackageName = "herbflow-desktop-$Version"
$ReleaseRoot = Join-Path $RepoRoot "release"
$PackageDir  = Join-Path $ReleaseRoot $PackageName
$ZipPath     = Join-Path $ReleaseRoot "$PackageName.zip"

# --- 1. Localizar o .exe buildado -------------------------------------------
# Desde 2026-09-26 o build do app já gera dist/HerbFlow.exe (ver
# pytkinter_iherbspec_parser/CLAUDE.md §116). O nome antigo
# (HerbFlow_iHerbSpec_Parser.exe, §55.3) fica só como reserva, para um
# dist/ de build antigo. Se os dois existirem, vale o mais NOVO -- um .exe
# velho esquecido em dist/ nunca entra no pacote por engano.
$PackagedExeName = "HerbFlow.exe"
$exeCandidate = @("HerbFlow.exe", "HerbFlow_iHerbSpec_Parser.exe") |
    ForEach-Object { Join-Path $ParserDist $_ } |
    Where-Object { Test-Path $_ } |
    Sort-Object { (Get-Item $_).LastWriteTime } -Descending |
    Select-Object -First 1
if (-not $exeCandidate) {
    Write-Error "HerbFlow.exe não encontrado em $ParserDist. Rode o build do PyInstaller no repo pytkinter_iherbspec_parser primeiro (scripts/build_exe.ps1)."
    exit 1
}
Write-Host "Usando o .exe: $exeCandidate ($((Get-Item $exeCandidate).LastWriteTime))"

# --- 2. Confirmar os dois datasets de exemplo -------------------------------
foreach ($ds in $SampleDataSets) {
    $meta = Join-Path $ds.Source $ds.MetadataFile
    $readings = Join-Path $ds.Source "readings"
    if (-not (Test-Path $meta) -or -not (Test-Path $readings)) {
        Write-Error "Dataset de exemplo incompleto em $($ds.Source) (esperado: $($ds.MetadataFile) + readings/)."
        exit 1
    }
}

# --- 3. Montar a pasta de release -------------------------------------------
if (Test-Path $PackageDir) {
    Remove-Item -Recurse -Force $PackageDir
}
New-Item -ItemType Directory -Force -Path $PackageDir | Out-Null

Copy-Item $exeCandidate (Join-Path $PackageDir $PackagedExeName)

# 2026-12-07: o atalho "Guia Completo (Online).html" SAIU do pacote -- o "?"
# no rodapé do app abre o guia online (app §154). O zip leva só o .exe.

foreach ($ds in $SampleDataSets) {
    $destDir = Join-Path $PackageDir "dataset_exemplo/$($ds.DestName)"
    New-Item -ItemType Directory -Force -Path $destDir | Out-Null
    Copy-Item (Join-Path $ds.Source $ds.MetadataFile) (Join-Path $destDir $ds.MetadataFile)
    Copy-Item -Recurse (Join-Path $ds.Source "readings") (Join-Path $destDir "readings")
}

# --- 4. Compactar ------------------------------------------------------------
if (Test-Path $ZipPath) {
    Remove-Item -Force $ZipPath
}
Compress-Archive -Path "$PackageDir/*" -DestinationPath $ZipPath

Write-Host "Release pronta: $ZipPath"
