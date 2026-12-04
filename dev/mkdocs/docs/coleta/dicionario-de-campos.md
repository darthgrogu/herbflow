# Dicionário de campos

Esta página lista todos os campos que aparecem na tabela da Coleta, com
origem, regra de preenchimento, tipo e descrição.

## Como ler as colunas de obrigatoriedade

- **No HerbFlow** — o que o aplicativo **cobra** de fato: é o que fica em
  vermelho no grid quando falta. **"Obrigatório, exceto referências"** quer
  dizer que as leituras de referência (branco/preto/calibração) são isentas.
- **No protocolo** — o que o protocolo iHerbSpec documenta. Ele **não é
  aplicado automaticamente**: alguns campos que o protocolo marca como
  obrigatórios (como `hasGlue`) o HerbFlow preenche com um valor padrão ou
  deixa passar sem bloquear. Para campos próprios do HerbFlow aparece "—".

As regras de preenchimento (obrigatório, formato numérico/inteiro/data,
padrão de texto, valor único) moram num **dicionário de campos central** do
aplicativo — o mesmo que alimenta o grid, a barra de status e a janela
Exportar, para que os três concordem entre si.

!!! info "Hoje: um protocolo fixo. Amanhã: multi-protocolo"
    A estrutura de campos do HerbFlow está montada, nesta versão, sobre a
    lógica do **iHerbSpec** — um protocolo de terceiros, usado aqui como
    referência inicial. O objetivo de longo prazo do projeto sempre foi
    **multi-protocolo**: permitir personalizar campos (criar, mapear,
    renomear) e instalar/atualizar outros protocolos além do iHerbSpec.

    **Isto ainda não existe nesta versão.** Não há, hoje, uma tela de
    mapeamento flexível de campos. O caminho até lá passa por esta mesma
    página ganhar, no futuro, uma interface para: ver quais protocolos
    padrão vêm instalados (iHerbSpec v1.2.1, por exemplo), editar/adicionar
    campos personalizados, salvar novos protocolos, e mapear cada campo
    (nome exibido ao usuário ↔ nome padrão do protocolo, tipo, valores
    possíveis, etc.). Por ora, o que você vê abaixo é o conjunto de campos
    **fixo** desta versão.

## Campos preenchidos por leitura

Estes campos variam linha a linha, conforme o espécime/tecido/classe de
alvo de cada leitura — a maioria é preenchida automaticamente pelo motor de
geração de lote, a partir do que você configura no cadastro de espécimes.

| Campo | Origem | No HerbFlow | No protocolo | Tipo | Descrição |
|---|---|---|---|---|---|
| `targetClass` | iHerbSpec v1.2.1 | Obrigatório | Obrigatório | ENUM | Texto livre ou código numerado dos Códigos de Classe Alvo (Tabela 4.5) descrevendo o tipo de tecido ou fundo que está sendo medido. Podem ser usados tanto códigos abreviados quanto códigos completos. |
| `measurementIndex` | iHerbSpec v1.2.1 | Obrigatório | Obrigatório | TEXT | O índice do número de medição é anexado ao nome do arquivo base (Parte 3, Tabela 3.2: IDX) para associar corretamente cada linha de metadados ao seu respectivo arquivo de medição. |
| `herbariumCode` | iHerbSpec v1.2.1 | Obrigatório | Obrigatório | TEXT | Acrônimo para herbário ou coleção (código Index Herbariorum). |
| `specimenId` | iHerbSpec v1.2.1 | Obrigatório, exceto referências | Obrigatório | TEXT | Identificador único da amostra ou registro. |
| `specimenIdClass` | iHerbSpec v1.2.1 | Obrigatório, exceto referências | Obrigatório | ENUM | Código de classe descrevendo o tipo de identificador fornecido em `specimenId`. Valores: `UUID`, `BarcodeId`, `PersistentId`, `CatalogNumber`, `CollectorNameAndNumber`, `AccessionNumber`, `TransientId`, `LocalDatabaseId`. |
| `scientificName` | iHerbSpec v1.2.1 | Opcional | Opcional | TEXT | Nome científico completo no nível de confiança mais baixo. |
| `identificationQualifier` | iHerbSpec v1.2.1 | Opcional | Opcional | TEXT | Incerteza na identificação taxonômica (Darwin Core). |
| `identifiedBy` | iHerbSpec v1.2.1 | Opcional | Opcional | TEXT | Pessoa/grupo que fez a identificação. |
| `dateIdentified` | iHerbSpec v1.2.1 | Opcional | Opcional | TEXT | Data de identificação. |
| `isTempControlled` | iHerbSpec v1.2.1 | Opcional | Opcional | BOOLEAN | O armazenamento possui controle ativo de temperatura? |
| `annualTempMin` | iHerbSpec v1.2.1 | Opcional | Opcional | NUMERIC | Temperatura mínima anual de armazenamento (°C). |
| `annualTempMax` | iHerbSpec v1.2.1 | Opcional | Opcional | NUMERIC | Temperatura máxima anual de armazenamento (°C). |
| `isHumidityControlled` | iHerbSpec v1.2.1 | Opcional | Opcional | BOOLEAN | O armazenamento possui controle ativo de umidade? |
| `annualHumidityMin` | iHerbSpec v1.2.1 | Opcional | Opcional | NUMERIC | Umidade relativa mínima anual de armazenamento (%). |
| `annualHumidityMax` | iHerbSpec v1.2.1 | Opcional | Opcional | NUMERIC | Umidade relativa máxima anual de armazenamento (%). |
| `isMounted` | :material-flag-variant-outline: **HerbFlow (INPA)** | Opcional | — | BOOLEAN | Campo próprio (não é do protocolo iHerbSpec): a amostra já está montada em exsicata, ou ainda está solta (não costurada na cartolina do herbário)? |
| `targetTissueId` | iHerbSpec v1.2.1 | Opcional | Opcional | TEXT | Índice de caracteres que rastreia as unidades de tecido medidas quando vários tecidos são medidos a partir de uma única amostra (ex.: twig1, twig2). |
| `tissueDevelopmentalStage` | iHerbSpec v1.2.1 | Opcional | Obrigatório | ENUM | Estágio de desenvolvimento do tecido, conforme codificado na Tabela 4.4 de Códigos de Classe de Estágio de Desenvolvimento. |
| `hasGlue` | iHerbSpec v1.2.1 | Opcional | Obrigatório | ENUM | Verdadeiro/Falso/Incerto: presença de cola na área de medição. |
| `hasNonGlueContamination` | iHerbSpec v1.2.1 | Opcional | Obrigatório | ENUM | Valores verdadeiros, falsos ou incertos que indicam a presença de um contaminante diferente de cola na área de medição. |
| `tissueNotes` | iHerbSpec v1.2.1 | Opcional | Opcional | TEXT | Texto livre para observações adicionais sobre a condição da amostra que possam auxiliar na interpretação dos dados espectrais. |
| `tissueLocation` | iHerbSpec v1.2.1 | Opcional | Opcional | TEXT (coordenadas) | Localização do tecido alvo na lâmina de herbário — coordenada X,Y em centímetros, com 0,0 no canto superior esquerdo. |
| `backgroundClass` | iHerbSpec v1.2.1 | Obrigatório, exceto referências | Obrigatório | ENUM | Código abreviado enumerado da Tabela 4.7 de Códigos de Classe de Fundo, descrevendo o tipo de fundo usado atrás do tecido alvo. |
| `hasLowReflectanceBackground` | iHerbSpec v1.2.1 | Opcional | Obrigatório | BOOLEAN | Verdadeiro ou falso: a afirmação de que o fundo possui baixa refletância (menos de 4% em toda a faixa espectral do instrumento) é falsa. |
| `backgroundDescription` | iHerbSpec v1.2.1 | Opcional | Obrigatório | TEXT | Descrição do material de fundo preto ou de outra cor, incluindo fabricante/produto quando disponível. |
| `hasBackgroundInMeasurement` | iHerbSpec v1.2.1 | Opcional | Obrigatório | BOOLEAN | Indica que o tecido alvo não cobre toda a área de medição e que o fundo faz parte da medição. |
| `percentBackgroundInMeasurement` | iHerbSpec v1.2.1 | Opcional | Opcional | INTEGER | Estimativa numérica da porcentagem da área de medição correspondente ao material de fundo. |
| `measurementFlags` | iHerbSpec v1.2.1 | Opcional | Opcional | ENUM | Descritores categóricos padronizados da condição do tecido (Tabela 4.6); múltiplos valores separados por uma barra vertical (`|`). |
| `comment` | iHerbSpec v1.2.1 | Opcional | Opcional | TEXT | Texto livre para quaisquer notas adicionais relevantes à medição. |
| `markerX` / `markerY` | :material-flag-variant-outline: **HerbFlow (INPA)** | Opcional | — | INTEGER | Coordenada, em pixel, do ponto marcado na foto do espécime — ver [Fotos e marcadores](fotos-e-marcadores.md). Vazio para leituras de referência ou espécimes sem foto anexada. |
| `markerFace` | :material-flag-variant-outline: **HerbFlow (INPA)** | Opcional | — | ENUM | Face da amostra em que a leitura foi feita: **frente** (a que aparece na foto) ou **verso** (a face oposta, no mesmo ponto). Vazio para leituras de referência. |
| `photoFile` | :material-flag-variant-outline: **HerbFlow (INPA)** | Opcional | — | TEXT | Nome do arquivo da foto do espécime (na pasta `photos/`) sobre a qual `markerX`/`markerY` foram marcados. |
| `family` | :material-flag-variant-outline: **HerbFlow (INPA)** | Opcional | — | TEXT | Família botânica do espécime (ex.: Fabaceae). Digitada ou importada — **nunca deduzida** do nome científico. Usada para organizar as leituras em pastas por taxonomia na exportação; vazia em linhas de referência. |
| `genus` | :material-flag-variant-outline: **HerbFlow (INPA)** | Opcional | — | TEXT | Gênero do espécime (ex.: Parkia). Digitado ou importado — **nunca deduzido** da primeira palavra do nome científico (em "Fabaceae sp." ela é a família). Usado para organizar as leituras por taxonomia na exportação; vazio em linhas de referência. |

## Campos preenchidos automaticamente (sessão + geração de nome)

Estes campos não variam por linha — vêm de um valor único, definido uma vez
na configuração de sessão/instrumento e copiado automaticamente para todas
as linhas. A exceção é `filename_prefix` (marcada abaixo): esse é
**calculado por linha**, não copiado da configuração — ver nota ao final da
tabela.

| Campo | Origem | No HerbFlow | No protocolo | Tipo | Descrição |
|---|---|---|---|---|---|
| `instrumentName` | :material-flag-variant-outline: **HerbFlow (INPA)** | Obrigatório | — | TEXT | Nome/identificador do instrumento configurado para a sessão. |
| `projectId` | iHerbSpec v1.2.1 | Obrigatório | Obrigatório | TEXT | Identificador único para o projeto de medição espectral. |
| `sessionId` | iHerbSpec v1.2.1 | Obrigatório | Obrigatório | TEXT | Identificador único para uma sessão de medição, gerado no formato AAAAMMDDHHMM. |
| `operator` | iHerbSpec v1.2.1 | Opcional | Opcional | TEXT | Nome(s) da(s) pessoa(s) que realizaram as medições. |
| `instrumentModel` | iHerbSpec v1.2.1 | Obrigatório | Obrigatório | TEXT | Nome do modelo do espectrômetro. |
| `instrumentSerialNumber` | iHerbSpec v1.2.1 | Obrigatório | Opcional | TEXT | Número de série do espectrômetro. |
| `opticalSetupDescription` | iHerbSpec v1.2.1 | Opcional | Obrigatório | TEXT | Descrição da configuração da sonda óptica. |
| `measurementSettings` | iHerbSpec v1.2.1 | Opcional | Obrigatório | TEXT | Configurações do instrumento para as medições. |
| `whiteReferenceDescription` | iHerbSpec v1.2.1 | Opcional | Obrigatório | TEXT | Material da referência branca. |
| `lightSourceType` | iHerbSpec v1.2.1 | Opcional | Opcional | TEXT | Fonte de luz para a configuração óptica. |
| `distanceTargetToSensor` | iHerbSpec v1.2.1 | Opcional | Opcional | NUMERIC | Distância (mm) entre o tecido alvo e a face do sensor. |
| `lensFieldOfView` | iHerbSpec v1.2.1 | Opcional | Opcional | NUMERIC | Ângulo (graus) do campo de visão do sensor. |
| `angleLightToSensor` | iHerbSpec v1.2.1 | Opcional | Opcional | NUMERIC | Ângulo (graus) da fonte de luz em relação ao sensor. |
| `measurementAreaDiameter` | iHerbSpec v1.2.1 | Opcional | Opcional | NUMERIC | Diâmetro (mm) da área do tecido iluminado. |
| `filename_prefix` :material-star-four-points-outline: | :material-flag-variant-outline: **HerbFlow (INPA)** | Obrigatório | — | TEXT | Prefixo **interno** que cria o vínculo (busca reversa) entre a linha de metadados e os arquivos físicos gerados pelo equipamento. **Não** é o nome de arquivo final do protocolo iHerbSpec — esse é construído depois, na exportação (ver [Pasta de trabalho e leituras](pasta-de-trabalho.md)). |

!!! note ":material-star-four-points-outline: `filename_prefix` é calculado, não copiado"
    Diferente dos outros campos desta tabela, `filename_prefix` é
    recalculado **a cada linha**, a partir do espécime/classe/índice daquela
    leitura específica — nunca é um valor fixo copiado da tela de
    configuração.

## O que é campo do protocolo e o que é próprio do HerbFlow

- **iHerbSpec v1.2.1** — vem do protocolo de referência atual, extraído
  diretamente da planilha oficial usada pelos testers do projeto.
- **HerbFlow (INPA)** — campo que este projeto adicionou por necessidade
  prática, sem existir (ainda) no protocolo oficial: `filename_prefix`
  (chave de busca interna), `instrumentName` (rótulo do instrumento),
  `isMounted` (se a exsicata já está montada), `family` e `genus` (taxonomia
  para organizar a exportação) e os campos da foto: `photoFile`,
  `markerX`/`markerY` e `markerFace`.
- **`specimenIdClass`** é um caso intermediário: nasceu de feedback de campo e
  reflete um qualificador que o próprio protocolo está considerando — o nome
  ainda pode mudar numa revisão futura do iHerbSpec.

## Novidades recentes

Registro rápido do que mudou, para quem já usou uma versão anterior do HerbFlow:

- **A partir da v0.3, não existe mais planilha Excel separada** — todos os
  campos abaixo são preenchidos direto na Coleta do `HerbFlow.exe`.
- **`photoFile`, `markerX`/`markerY` e `markerFace`** são campos novos, do
  recurso de foto + marcação do ponto de leitura (v0.3).
- **`family` e `genus`** são campos novos da v0.3, usados para exportar as
  leituras organizadas por taxonomia.
- **As regras de obrigatoriedade** agora vêm de um dicionário central — por isso
  o grid acusa, na hora, casos que antes só a exportação descobria (como
  `projectId` ou `backgroundClass` vazios).
- **`isMounted`** e o código de tecido **`TG` (Twig/Galho)** são campos
  adicionados a partir de feedback de coleta real, ainda na era da
  planilha.
- **`specimenIdClass`** é o nome atual do campo que já foi chamado de
  `specimenIdType` e, depois, `specimenIdDescription` — mesmo significado, só
  o rótulo mudou. Ele é **obrigatório** nas leituras de tecido e de papel;
  só as leituras de referência (branco/preto) são isentas.
- **`referenceSerialNumber`** (serial do padrão de referência calibrado) foi
  removido temporariamente — não é um campo esperado no momento.
