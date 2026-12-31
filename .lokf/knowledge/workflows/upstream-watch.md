---
type: Service
id: https://w3id.org/lmodel/fluxnova-bpm-platform/knowledge/workflows/upstream-watch
genre: reference
title: Upstream watch (upstream-watch.yaml)
description: The weekly check of FINOS's tags, the files the converters read and FINOS's main branch, which opens or comments on an issue when a check fails, closes it when a run passes, and tolerates one week a source does not answer.
resource: .github/workflows/upstream-watch.yaml
sources:
  - id: upstream-watch.yaml
    resource: .github/workflows/upstream-watch.yaml
generated:
  by: process:ktl-librarian
  at: "2026-12-29T13:48:58Z"
  revision: "a28171e882fc90127cc52d9a021654f517b9341e"
status: draft
---

# Upstream watch (upstream-watch.yaml)

The workflow runs on Mondays at 07:00 UTC and runs `scripts/check_upstream_release.py`. A failing check fails the run and opens an issue, or comments on the one already open. A source that does not answer fails the run only when it did not answer the week before either, and a run that passes closes the issue.[^upstream-watch.yaml]

[^upstream-watch.yaml]: .github/workflows/upstream-watch.yaml
