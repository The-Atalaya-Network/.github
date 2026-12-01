# Hub agent rules

This repository is the hub. Project trees live in ignored folders named `*.atalaya.network/` and are separate git repos.

- Do not `git add` a project tree, a GeoPackage, a raster, a `.3dm`, a secret, or a personal path.
- The creation brief `PLAN-2026-10-21-vision-without-cimbra.md` predates this rule; its absolute paths are redacted, and no new file may reintroduce one.
- Do not put API keys, connection strings, or home-directory paths in `conversations/`.
- Change `catalog.yaml` status to `created` only after that project's own repo exists.
- Do not invent a shared schema. Relations go through `relations.yaml`.
- Do not start PostGIS, Docker, Rhino, a crawler, or a cloud batch from the hub.
