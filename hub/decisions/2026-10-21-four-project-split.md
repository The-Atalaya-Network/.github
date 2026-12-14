# Four projects plus a hub

Date: 2026-10-21

Status: accepted (the Insitu decision is superseded by [2026-12-14-insitu-pivot](2026-12-14-insitu-pivot.md))

## Decisions

- **Four projects plus a hub**, not one repo and not one database. The hub records intent and relations; each project is its own git repo in an ignored folder.
- **Cimbra is out of scope for creation.** It is not installed, called, or used as the mechanism for producing this layout.
- **Insitu v1 is an interactive local Rhino 8 + Grasshopper recipe for one UPZ.** Heron is pinned, not forked. No `.gha` until the recipe is stable. G-Loom is optional and not installed now.
- **Mensura owns metrics packages only.** Urbano and Decoding Spaces are later pins, not installs. The working name Mensura stands.
- **`bogota-postgis` holds open data.** Source schemas later: `ideca`, `idiger`, `osm`. Working schema later: `bogota`. Runtime later: Docker Compose, not started during scaffolding. Connection settings only in `.env.example`.
- **City DEM/DSM later live as Cloud Optimized GeoTIFFs.** PostGIS stores path, extent, SRID, vertical datum, and a tile index. It does not store the rasters as blobs in git.
- **`bogota-observe` v1 is contract-only.** Each source gets its own database later. Adapters are not implemented.
- **No QGIS step.** GDAL is the reprojection tool.
- **Sample GIS and DVC wait** for an explicit later yes.

## Consequences

- Keys and the per-UPZ export are the only coupling between projects; `relations.yaml` is the single record of it.
- Nothing joins across databases until a real key table exists. `postgres_fdw` is deferred.
- Scaffolding creates folders, docs, and pins only. No container, database, ingest, crawler, or model runs.
