# The system split

Date: 2026-10-21

A plain-language summary of the conversation that produced the four-project layout.

## Why a hub exists

The four pieces of this work answer four different questions: what the city physically looks like, what its numbers say, where its open spatial data lives, and what its listings and places say. They were drifting toward one repository and one database because that is the easy default. The hub exists so the reasons, the boundaries, and the relations between them are written down somewhere that is not any one project's code. It is an index. It does not hold code, data, or git history.

## Why Insitu is local-first

The modelling work happens in Rhino 8 and Grasshopper, on a person's machine, interactively. A single UPZ is a small enough unit to load, look at, change, and look at again. That loop is the product in v1. A batch service that generates the whole city can come later, but it does not exist yet, and building it first would remove the loop that makes the model good. So the recipe stays local, one UPZ, no live database connection, no compiled `.gha`.

Heron, an upstream Grasshopper GIS plugin, adapts the GIS inside that recipe. It is pinned rather than forked, so city meaning stays in Insitu's own components and the GIS plumbing stays upgradeable.

## Why Mensura has no database

Metrics are a calculation, not a record. The caller brings one declared input package and gets back one declared metric package that joins on the same published keys. If Mensura kept a database it would need its own copy of the city, its own schema, and eventually its own version of the keys — a second source of truth for something it does not own. Keeping it as a stateless function of an input package keeps it small and keeps the schema question in one place.

Its engines, Urbano and Decoding Spaces, are later pins. Naming them now records the intent without pretending they are installed.

## Why PostGIS exports a package instead of serving live SQL

Grasshopper can reach a database, and it would be convenient. It is also how a local recipe acquires a live dependency on a server, a credential, a network, and a table that can change underneath it while someone is modelling. Exporting one GeoPackage per UPZ makes the input a file: versionable, comparable, checkable, and safe to open with no server running. The same export feeds Mensura, so both consumers read the identical artifact.

The database stays the place where open spatial data is staged, keyed, and reprojected. It is not the runtime interface. GDAL does the reprojection, because a horizontal reprojection is not a vertical-datum transformation and the tooling should not blur that.

## Why Observe does not share the open-data schema

Listing sites and places APIs are commercial sources with their own terms, their own identity problems, and their own failure modes. Their payloads are not open data and should never be written into the open-data schema. Each source gets its own database later, so one source's terms or breakage cannot force a change on the others or on `bogota-postgis`.

What Observe does share is the key vocabulary: código predial, CHIP, UPZ code, lot geometry, and only where a source actually provides a value that can be tied to those keys. v1 is the contract — five folders, five documents, no adapter, no crawler, no client.
