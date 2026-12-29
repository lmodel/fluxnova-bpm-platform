---
type: Dataset
id: https://w3id.org/lmodel/fluxnova-bpm-platform/knowledge/datasets/adapt-copy
genre: reference
title: The schema's adapt copy
description: "`.lokf/schema/fluxnova_bpm_platform.yaml`, the copy `lokf adapt` writes from the schema for the bundle: which classes it roots on Concept, which names it renames, and how a release attaches it."
resource: .lokf/schema/fluxnova_bpm_platform.yaml
derivedFrom:
  - https://w3id.org/lmodel/fluxnova-bpm-platform/knowledge/datasets/fluxnova-linkml-schema
sources:
  - id: linkml-readme.md
    resource: .linkml/README.md
    title: Knowledge Trust Ladder (KTL)
generated:
  by: process:ktl-librarian
  at: "2026-11-07T15:07:04Z"
  revision: "d890a1df1ffbe12d3884281a231c922d4f73fad2"
status: draft
verified:
  - by: process:ktl-librarian
    at: "2026-12-29T13:48:58Z"
---

# The schema's adapt copy

`just lokf-adapt` writes `.lokf/schema/fluxnova_bpm_platform.yaml` from the schema, and `just lokf-adapt-check` says when it is stale.[^linkml-readme.md] In the copy, every class that carries the schema's identifier, `id`, descends from LOKF's `Concept`. The BPMN classes carry no identifier.[^linkml-readme.md] Once `KNOWLEDGE_RELEASE_ENABLED` is `true`, a release whose bundle or schema changed carries the copy as `schema-<tag>-fluxnova-bpm-platform.yaml`.[^linkml-readme.md]

[^linkml-readme.md]: .linkml/README.md, Knowledge Trust Ladder (KTL)
