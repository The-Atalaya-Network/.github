# Insitu pivot

Date: 2026-12-14

Status: accepted

Supersedes the Insitu line of [2026-10-21-four-project-split](2026-10-21-four-project-split.md).

## Decisions

- **Insitu is urban analysis and modelling** for architects and urbanists, not a single Grasshopper recipe for one UPZ.
- **Host:** Rhino 9, Grasshopper 1 and 2, and Hops.
- **Current focus:** 3D city models from GIS data. Analyses, what-if scenarios and simulation come later.
- **First city:** Bogotá.
- **Proposed architecture:** a Rust core with no Rhino or GDAL dependency, a thin C# layer for Rhino, GH1 and GH2, and Python for the data pipeline and Hops services. Details in the Insitu repo's `docs/architecture.md`.
- **No longer binding for Insitu:** Heron as the only GIS adapter, the one-UPZ-only scope, the no-`.gha` rule, and the Rhino 8 target.

- **Insitu owns its data.** Its own pipeline is the only source of its Bogotá data. It does not consume the `bogota-postgis` per-UPZ export. `bogota-postgis` stays a separate project and still feeds `mensura`.

## Open

- Open Insitu decisions are tracked in the Insitu repo's `docs/decisions.md`.
