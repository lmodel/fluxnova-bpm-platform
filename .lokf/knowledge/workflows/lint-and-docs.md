---
type: Service
id: https://w3id.org/lmodel/fluxnova-bpm-platform/knowledge/workflows/lint-and-docs
genre: reference
title: Lint and docs (lint-and-docs.yaml)
description: "Static checks of the shell scripts, workflows and prose this project adds beside FINOS's tree: ShellCheck, actionlint, markdownlint, lychee and codespell, never over FINOS's files."
resource: .github/workflows/lint-and-docs.yaml
sources:
  - id: lint-and-docs.yaml
    resource: .github/workflows/lint-and-docs.yaml
generated:
  by: process:ktl-librarian
  at: "2026-11-07T03:39:33Z"
  revision: "e051a462f92800d53d1d930a75673de63176267a"
status: draft
verified:
  - by: process:ktl-librarian
    at: "2026-12-29T13:48:58Z"
---

# Lint and docs (lint-and-docs.yaml)

The workflow checks only what this project adds, and leaves FINOS's files as FINOS writes them. It also runs on Mondays at 06:00 UTC to find links that no longer work.[^lint-and-docs.yaml]

[^lint-and-docs.yaml]: .github/workflows/lint-and-docs.yaml
