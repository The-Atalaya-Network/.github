# Create the Atalaya Bogotá vision without Cimbra

Date: 2026-10-21

Place: `<hub>`

This file is the plan. It does not create the hub, the four projects, a git commit, a database, or a sample. A later session executes it only when told to execute this file.

Cimbra is not part of this path. Do not install it, call it, or translate these steps into a Cimbra change plan. The older note at `<plan-archive>/.opencode/plan/2026-10-21-atalaya-hub-four-projects.md` is superseded for creation. Read it only if a sentence here is unclear. Do not follow its Cimbra steps.

## What this builds

The parent folder is a hub. It records why each project exists, what it is for, the decisions and conversations that created it, and how the four projects relate. It does not store their code, data, or git history.

Four projects sit beside that record. They meet only through published keys and one export. They do not share a schema, a database, or a monorepo.

| Folder | Role |
| --- | --- |
| `insitu.atalaya.network` | Grasshopper recipe that models one Bogotá UPZ in Rhino 8. Heron is the GIS adapter. v1 does not fork Heron. |
| `mensura.atalaya.network` | One declared input package in, one declared metric package out. No database. Urbano and Decoding Spaces are later pin files, not installs. |
| `bogota-postgis.atalaya.network` | Open spatial data for the city, stable keys, GDAL reprojection, and a per-UPZ export. No QGIS. |
| `bogota-observe.atalaya.network` | Contracts for Fincaraiz, Metrocuadrado, Ciencuadras, TripAdvisor, and Google Places. One database per source, later. v1 is the contract only. |

Published keys are the only join: código predial, CHIP, UPZ code, and lot geometry. The other shared artifact is the per-UPZ export from `bogota-postgis`: one GeoPackage and, when needed, one clipped terrain raster. Mensura returns one metric table per run. Insitu builds massing, a terrain mesh, and a small manifest (UPZ code, source ids, CRS, vertical datum, height rule). Observe may store the same keys, in its own database per source. `postgres_fdw` is not part of v1. It waits until a real key table exists, and then it only reads across databases.

## Rules that apply to every step

- Create files by hand: folders, Markdown, YAML, pin files, `.gitkeep`, `.gitignore`, `.env.example`. No generator CLI.
- The hub git repo ignores `*.atalaya.network/`. Commit that ignore before the first project repo exists.
- Each project is its own git repo inside an ignored folder. The hub does not track project contents.
- Sample GIS stays out of git. No DVC unless a later message says yes.
- Secrets, API keys, and personal paths stay out of `conversations/` and out of git.
- Do not ingest data, start Docker, start PostGIS, crawl a site, call Google Places, copy a Heron source file, build a `.gha`, install G-Loom, or call `compute.atalaya.network`.
- Do not pick the working CRS in this scaffolding pass. Record the candidates only.
- A reprojection must not silently turn ellipsoidal heights into orthometric heights.
- Reprojection, when it later happens, is GDAL only: `ogr2ogr -t_srs` for vectors, `gdalwarp -t_srs` for rasters.
- Heron stays upstream: https://github.com/blueherongis/Heron. Pin a revision. Confirm that revision's LICENSE before copying any of it. A live Heron `PG:` connection waits until the pinned build includes GDAL's PostgreSQL driver.
- City meaning lives in Insitu components. Heron is the GIS adapter unless a measured gap is filed upstream and upstream will not take it.
- A `.gh` file is a recipe inside Rhino, not a standalone app. v1 is local and interactive, for one UPZ. The UPZ name is a parameter in `docs/data-contract.md` (Chapinero or Teusaquillo). No live SQL.
- `compute.atalaya.network` is a later batch host, not the authoring tool.
- glTF or 3D Tiles are later outputs, not v1.

## Order of work

Do these in order. Stop if a step would need a decision marked open below.

1. Confirm `<hub>` contains only this plan (and anything the user added on purpose). It is not a git repo yet.
2. Add the hub files in [Hub layout](#hub-layout). Do not create the four project folders yet.
3. `git init` the parent folder. First commit is the hub only, including `.gitignore` with `*.atalaya.network/`. Message intent: record the hub ignore before any project repo exists.
4. Create the four folders. `git init` each one separately. First commit of each is its starter tree from the layouts below.
5. After a project repo exists, set that entry in the hub `catalog.yaml` from `approved` to `created` and commit that status change on the hub only.
6. Stop. Do not open Rhino, Docker, QGIS, or a browser against a listing site.

The five read-only agents are a later pass. See [Agents, later](#agents-later). Do not run them while creating files.

## Hub layout

```text
Atalaya.Network/
  README.md
  AGENTS.md
  catalog.yaml
  relations.yaml
  .gitignore
  PLAN-2026-10-21-vision-without-cimbra.md
  decisions/
    2026-10-21-four-project-split.md
  conversations/
    2026-10-21-system-split.md
```

Keep this plan file. It is the creation brief, not a project.

### `.gitignore`

```gitignore
*.atalaya.network/
.env
**/.env
conversations/**/*secret*
conversations/**/*credential*
```

### `catalog.yaml`

Status moves `proposed` → `approved` → `created`. The split is already approved, so the first committed catalog uses `approved`. Change a row to `created` only after that folder is a git repo with its starter commit. Do not mark `created` in advance.

```yaml
name: atalaya.network
role: hub
tracks_project_contents: false
projects:
  - id: insitu
    folder: insitu.atalaya.network
    status: approved
    purpose: Local Rhino 8 + Grasshopper recipe for one Bogotá UPZ. Heron adapts GIS. Insitu owns city meaning.
  - id: mensura
    folder: mensura.atalaya.network
    status: approved
    purpose: One declared input package in, one declared metric package out. No database and no second key system.
  - id: bogota-postgis
    folder: bogota-postgis.atalaya.network
    status: approved
    purpose: Open spatial data, stable keys, GDAL reprojection, per-UPZ export. No QGIS.
  - id: bogota-observe
    folder: bogota-observe.atalaya.network
    status: approved
    purpose: Per-source contracts for listing and places data. v1 implements no adapter.
```

### `relations.yaml`

```yaml
shared_schema: false
join: published_keys_only
keys:
  - codigo_predial
  - chip
  - upz_code
  - lot_geometry
flows:
  - from: bogota-postgis
    to: [insitu, mensura]
    artifact: per-UPZ GeoPackage, plus a clipped terrain raster when the recipe needs terrain
  - from: mensura
    to: [insitu]
    artifact: one metric table per run
  - from: insitu
    to: []
    artifact: massing, terrain mesh, manifest (UPZ code, source ids, CRS, vertical datum, height rule)
  - from: bogota-observe
    to: []
    note: May store the same keys. One database per source. Never write commercial pages or API payloads into bogota-postgis.
later:
  - postgres_fdw reads across databases only after a real key table exists
```

### `README.md`

Write a short hub readme:

- This folder is the index, not the code.
- Name the four projects, one sentence of purpose each, and point to `catalog.yaml`, `relations.yaml`, `decisions/`, and `conversations/`.
- State that project folders are gitignored here and each is its own repo.
- State that keys and the per-UPZ export are the only coupling.
- Point to this plan as the creation brief. Say Cimbra is not used.

### `AGENTS.md`

```markdown
# Hub agent rules

This repository is the hub. Project trees live in ignored folders named `*.atalaya.network/` and are separate git repos.

- Do not `git add` a project tree, a GeoPackage, a raster, a `.3dm`, a secret, or a personal path.
- Do not put API keys, connection strings, or home-directory paths in `conversations/`.
- Change `catalog.yaml` status to `created` only after that project's own repo exists.
- Do not invent a shared schema. Relations go through `relations.yaml`.
- Do not start PostGIS, Docker, Rhino, a crawler, or a cloud batch from the hub.
```

### `decisions/2026-10-21-four-project-split.md`

Record these as accepted:

- Four projects plus a hub, not one repo and not one database.
- Cimbra is out of scope for creation.
- Insitu v1 is an interactive local Rhino 8 + Grasshopper recipe for one UPZ. Heron is pinned, not forked. No `.gha` until the recipe is stable. G-Loom is optional and not installed now.
- Mensura owns metrics packages only. Urbano and Decoding Spaces are later pins. The working name Mensura stands.
- `bogota-postgis` holds open data. Source schemas later: `ideca`, `idiger`, `osm`. Working schema later: `bogota`. Runtime later: Docker Compose, not started during scaffolding. Connection settings only in `.env.example`.
- City DEM/DSM later live as Cloud Optimized GeoTIFFs. PostGIS stores path, extent, SRID, vertical datum, and a tile index. It does not store the rasters as blobs in git.
- `bogota-observe` v1 is contract-only. Each source gets its own database later. Adapters are not implemented.
- No QGIS step. GDAL is the reprojection tool.
- Sample GIS and DVC wait for an explicit later yes.

### `conversations/2026-10-21-system-split.md`

Summarize the split in plain sentences: why the hub exists, why Insitu is local-first, why Mensura has no database, why PostGIS exports a package instead of serving live SQL to Grasshopper, and why Observe does not share the open-data schema. No secrets, no machine paths, no API keys.

## Insitu layout

```text
insitu.atalaya.network/
  README.md
  AGENTS.md
  .gitignore
  docs/
    data-contract.md
    height-rule.md
  definitions/
    .gitkeep
  references/
    heron.pin
  samples/
    .gitkeep
```

`.gitignore`:

```gitignore
.env
*.gpkg
*.tif
*.tiff
*.3dm
*.glb
*.gltf
*.obj
*.fbx
*.zip
*.7z
```

`references/heron.pin` records the upstream URL `https://github.com/blueherongis/Heron`, a field `revision:` left blank until a human pins a commit, and a line that LICENSE must be confirmed on that revision before any copy. Do not vendor Heron.

`docs/data-contract.md` states:

- Input is one per-UPZ GeoPackage plus an optional clipped DEM/DSM.
- UPZ is a parameter. Initial candidates: Chapinero or Teusaquillo. Do not hard-code one in code; this doc holds the current choice once a human picks it. Until then write `undecided`.
- No live SQL in v1.
- Output manifest fields: UPZ code, source ids, CRS, vertical datum, height rule.
- Outputs of the recipe: massing and a terrain mesh. File formats for those outputs are not committed as sample binaries.

`docs/height-rule.md` states the open choice without picking it: Copernicus GLO-30, an IDECA or IDIGER DEM/DSM, or cadastral floors/height. The rule must name the vertical datum. Do not treat ellipsoidal height as orthometric.

`README.md` says this is a Grasshopper recipe for one UPZ, that Heron is the GIS adapter, that v1 does not fork Heron, and that a `.gh` is not an application. Point at the two docs and the pin file.

`AGENTS.md`:

```markdown
# Insitu agent rules

- Keep city meaning in this repo. Heron stays the GIS adapter.
- Do not fork Heron, copy Heron sources, or add a `.gha` in v1.
- Do not commit GeoPackages, rasters, `.3dm`, or other large binaries. `samples/` stays empty aside from `.gitkeep`.
- Do not open a live database connection from the recipe in v1.
- Do not install G-Loom or call `compute.atalaya.network` unless a later instruction says so.
- Do not silently change vertical datum during a reprojection note or a height rule.
```

`definitions/` holds only a `.gitkeep`. No component code yet.

## Mensura layout

```text
mensura.atalaya.network/
  README.md
  AGENTS.md
  .gitignore
  docs/
    input-package.md
    metric-package.md
  definitions/
    .gitkeep
  engines/
    urbano.pin
    decoding-spaces.pin
  outputs/
    .gitkeep
```

`.gitignore`:

```gitignore
.env
*.gpkg
*.csv
*.parquet
*.tif
*.tiff
outputs/**
!outputs/.gitkeep
```

`docs/input-package.md` describes one declared input: the per-UPZ export (GeoPackage, and terrain only if a metric needs it) plus the published keys. It does not define a second key system.

`docs/metric-package.md` describes one declared output per run: a metric table the caller can join back on those same keys. Name no metric as mandatory in v1. The package shape is the contract.

`engines/urbano.pin` and `engines/decoding-spaces.pin` say the engine is not installed. Each pin has `status: later`, a blank `revision:`, and a blank `upstream:` for a human to fill. Do not download either engine.

`README.md` says Mensura measures. It does not store the city. PostGIS owns open spatial data. Insitu owns the 3D recipe.

`AGENTS.md`:

```markdown
# Mensura agent rules

- Mensura owns no database.
- Do not invent a second key system. Join only on código predial, CHIP, UPZ code, and lot geometry.
- One input package in, one metric package out.
- Do not install Urbano or Decoding Spaces. The pin files are placeholders.
- Do not commit metric outputs. `outputs/` keeps only `.gitkeep`.
```

## bogota-postgis layout

```text
bogota-postgis.atalaya.network/
  README.md
  AGENTS.md
  .gitignore
  .env.example
  docker-compose.yml
  docs/
    keys.md
    crs.md
  db/
    init/
      .gitkeep
  ingest/
    .gitkeep
  export/
    .gitkeep
  sql/
    .gitkeep
  data/
    .gitkeep
```

`.gitignore`:

```gitignore
.env
data/**
!data/.gitkeep
*.gpkg
*.tif
*.tiff
*.geojson
*.shp
*.shx
*.dbf
*.prj
*.zip
```

`.env.example` contains only placeholders, no real passwords:

```dotenv
POSTGRES_DB=bogota
POSTGRES_USER=bogota
POSTGRES_PASSWORD=change-me
POSTGRES_PORT=5432
```

`docker-compose.yml` is a single PostGIS service using an official `postgis/postgis` image, wired to those variable names, with `db/init` mounted for first-boot SQL. Do not run `docker compose up`. Do not pin an image digest unless the current official tag was looked up in that later session; if it cannot be verified, write `postgis/postgis:16-3.4` as a documented default and say in the README that it was not started and not verified during scaffolding.

`docs/keys.md` defines the published keys and says they are the only join to Insitu, Mensura, and Observe:

- código predial
- CHIP
- UPZ code
- lot geometry

`docs/crs.md` records candidates EPSG:9377 and EPSG:3116. It states that the working CRS is not chosen. It states that `ogr2ogr -t_srs` and `gdalwarp -t_srs` are the only reprojection tools, and that a horizontal reprojection must not be treated as a vertical-datum transformation.

`README.md` states:

- Source schemas, when data later arrives: `ideca`, `idiger`, `osm`.
- Working schema: `bogota`.
- Export to Insitu and Mensura: one GeoPackage per UPZ, plus one clipped terrain raster when needed.
- DEM/DSM files are Cloud Optimized GeoTIFFs on disk. The database stores path, extent, SRID, vertical datum, and a tile index.
- IDECA / Catastro extracts are not copied or served until their license is checked.
- QGIS is not a step in this repo.
- Compose is not started by scaffolding.

`AGENTS.md`:

```markdown
# bogota-postgis agent rules

- Open spatial data only. Listing pages and places payloads belong in bogota-observe, in separate databases.
- Do not commit data files, extracts, or rasters.
- Do not start Docker or apply SQL against a live server during scaffolding.
- Do not add a QGIS project, plugin, or processing step.
- Do not choose the working CRS until a real extract has been read. Keep EPSG:9377 and EPSG:3116 as candidates in docs/crs.md.
- Do not add postgres_fdw until a real key table exists. If it is added later, it is read-only across databases.
- Reproject with GDAL (`ogr2ogr -t_srs`, `gdalwarp -t_srs`) only.
```

`sql/`, `ingest/`, `export/`, and `db/init/` stay empty aside from `.gitkeep`. No ingest script yet.

## bogota-observe layout

```text
bogota-observe.atalaya.network/
  README.md
  AGENTS.md
  .gitignore
  .env.example
  docs/
    sources.md
    keys.md
  sources/
    fincaraiz/
      README.md
    metrocuadrado/
      README.md
    ciencuadras/
      README.md
    tripadvisor/
      README.md
    google-places/
      README.md
```

`.gitignore`:

```gitignore
.env
*.sqlite
*.sqlite3
*.db
*.json
*.csv
*.har
```

Do not gitignore the source README files. Do ignore captured payloads.

`.env.example` lists empty placeholders only:

```dotenv
GOOGLE_PLACES_API_KEY=
```

No other key names unless a source README already says that source needs one. Do not invent tokens.

`docs/sources.md` lists the five sources. For each: one database later, adapter not implemented, commercial pages and API payloads never go into `bogota-postgis`.

`docs/keys.md` repeats the same four published keys and says Observe does not define new city keys.

Each `sources/<name>/README.md` uses the same shape:

```markdown
# <source>

Adapter: not implemented.

Database: its own, later. Not the bogota-postgis database.

Stored keys, when a later adapter exists: código predial, CHIP, UPZ code, lot geometry, only where the source actually provides a value that can be tied to those keys.

Do not commit pages, API payloads, or keys.

Terms, storage boundary, and key handling are still open. Do not crawl or call this source in v1.
```

`README.md` says v1 is the contract: five source folders, no adapter, no crawler, no client.

`AGENTS.md`:

```markdown
# bogota-observe agent rules

- v1 is contract-only. Do not implement a crawler, scraper, or API client.
- Each source will have its own database. Do not create that database now.
- Do not write commercial pages or API payloads into bogota-postgis or into this git repo.
- Do not commit API keys. `.env.example` stays empty of real values.
- Use the published keys only. Do not invent a parallel identifier system.
```

## Agents, later

After the five git repos exist, a separate instruction may run five read-only agents, one per repo (hub, Insitu, Mensura, bogota-postgis, bogota-observe).

- Model: Deepseek 4.1 Flash, and only that model.
- Before launching, resolve the OpenCode model id. If that id is missing, stop. Do not substitute another model.
- Each agent may read its own repo and report gaps against this plan.
- None of them may write into the trees, commit, ingest, or start a service.

Skip this whole section if the executing session was not asked to run the agents.

## Open, and not a reason to stop scaffolding

Leave these undecided in the docs. Do not resolve them while creating folders.

- Working CRS, after a real extract is read. Candidates stay EPSG:9377 and EPSG:3116.
- Height source: Copernicus GLO-30, IDECA or IDIGER DEM/DSM, or cadastral floors/height. Vertical datum stays explicit.
- IDECA / Catastro license, before any extract is copied or served.
- Crawler and Google Places terms, what may be stored, and how API keys are handled.
- The Heron revision pin, and whether that build's GDAL includes the PostgreSQL driver.
- Which single UPZ the first recipe uses (Chapinero or Teusaquillo).
- Whether a later product must run without a person opening Rhino.
- Interactive recipe versus generated city tiles. v1 remains the interactive recipe.

## Out of this plan until a later yes

Data ingest, sample GIS in git, DVC, a Heron fork, any copy of Heron source, a `.gha`, G-Loom, Rhino.Compute batch, `docker compose up`, a loaded database, `postgres_fdw`, a crawler, a Google Places client, API keys in git, and any QGIS step.

## Done when

- This plan is still in the hub folder.
- The hub is a git repo whose first commit contains `.gitignore` with `*.atalaya.network/` and does not contain the four project trees.
- Each project folder is its own git repo with the starter files above and an empty data/sample surface.
- `catalog.yaml` shows `created` only for repos that already have that starter commit.
- `relations.yaml` is the only description of how the four meet.
- No container is running, no sample file was committed, and no secret was written.
