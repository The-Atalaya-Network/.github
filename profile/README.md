# The Atalaya Network

Open urban data and parametric AEC tooling — from Bogotá city data to version-controlled Grasshopper definitions and Revit-integrated material catalogs.

> **This repo is the org hub.** The map below is canonical. Machine-readable catalog, relations, decision records and conversation summaries live in [`hub/`](https://github.com/The-Atalaya-Network/.github/tree/main/hub).
> **Status & roadmap:** [Atalaya Network project board](https://github.com/orgs/The-Atalaya-Network/projects)

## Architecture map

```mermaid
flowchart LR
  subgraph Bogota["Bogotá city-data system"]
    BP["bogota-postgis<br>open spatial data + per-UPZ export"]
    BO["bogota-observe<br>commercial source contracts"]
    ME["mensura<br>metric packages"]
    IN["insitu<br>urban analysis + modelling<br>Rhino 9 / Grasshopper"]
    BP -->|GeoPackage per UPZ| ME
    ME -->|metric table| IN
    BO -.->|published keys only| BP
  end

  subgraph AEC["AEC / Grasshopper tooling"]
    CI["Cimbra<br>project scaffolder"]
    GL["G-Loom<br>version control for Grasshopper"]
    RIR["rir.atalaya.network<br>Rhino.Inside.Revit fork"]
    PO["Portal<br>Grasshopper IPC"]
    CI -->|scaffolds G-Loom-ready repos| GL
    RIR -.->|hosts Rhino/GH inside Revit| GL
    PO -.->|IPC for GH definitions| GL
  end

  CN["Co-Nexa<br>supplier catalog → Revit materials"]
  CN -.->|planned Revit adapter| RIR

  HUB[".github<br>org profile + hub"]
  HUB -.->|catalogs| Bogota
  HUB -.->|catalogs| AEC
  HUB -.->|catalogs| CN
```

Solid arrows are implemented flows; dotted arrows are conceptual or planned integrations. Within the Bogotá system the only joins are the published keys (código predial, CHIP, UPZ code, lot geometry) and the per-UPZ GeoPackage export — no shared schema, no monorepo. Insitu builds its own data with its own pipeline and does not consume the `bogota-postgis` export.

## Repositories

### Bogotá city-data system

| Repository | Purpose | Status |
| --- | --- | --- |
| [bogota-postgis](https://github.com/The-Atalaya-Network/bogota-postgis) | Open spatial data, stable keys, GDAL reprojection, per-UPZ export | Scaffold |
| [bogota-observe](https://github.com/The-Atalaya-Network/bogota-observe) | Per-source contracts for listing and places data; isolated per-source databases | Scaffold |
| [mensura](https://github.com/The-Atalaya-Network/mensura) | One declared input package in, one metric package out | Scaffold |
| [insitu](https://github.com/The-Atalaya-Network/insitu.atalaya.network) | Urban analysis and modelling for Rhino 9 and Grasshopper 1 & 2 — 3D city models from GIS data, starting with Bogotá | Scaffold |

### AEC / Grasshopper tooling

| Repository | Purpose | Status |
| --- | --- | --- |
| [Cimbra](https://github.com/The-Atalaya-Network/Cimbra) | Desktop/CLI scaffolder for AEC repos: Git, DVC, G-Loom-ready folders | Released · 0.4.6 |
| [G-Loom](https://github.com/The-Atalaya-Network/G-Loom) | Commits, branches, tags and visual diffs for Grasshopper definitions | Active · 0.2.1 |
| [rir.atalaya.network](https://github.com/The-Atalaya-Network/rir.atalaya.network) | Fork of Rhino.Inside.Revit with Atalaya-specific components | Active fork |
| [Portal](https://github.com/The-Atalaya-Network/Portal) | Grasshopper IPC over UDP, WebSockets, pipes, memory-mapped files | Released · 0.5.2 fork |

### Co-Nexa

| Repository | Purpose | Status |
| --- | --- | --- |
| [Co-Nexa](https://github.com/The-Atalaya-Network/Co-Nexa) | Evidence-backed Colombian material catalog → reviewed Revit materials, quantities and dated costs | Active |

### Hub

| Repository | Purpose |
| --- | --- |
| [.github](https://github.com/The-Atalaya-Network/.github) | This org profile + hub. [`hub/catalog.yaml`](https://github.com/The-Atalaya-Network/.github/blob/main/hub/catalog.yaml) lists every repo; [`hub/relations.yaml`](https://github.com/The-Atalaya-Network/.github/blob/main/hub/relations.yaml) records how they meet; [`hub/decisions/`](https://github.com/The-Atalaya-Network/.github/tree/main/hub/decisions) and [`hub/conversations/`](https://github.com/The-Atalaya-Network/.github/tree/main/hub/conversations) keep the decision history. |
