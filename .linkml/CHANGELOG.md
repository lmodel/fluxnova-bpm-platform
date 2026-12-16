# Changelog

All notable changes to this project are documented here. The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

The `v0.0.0` tag is a baseline, not a release: it marks where versioning starts so the first real release is `0.1.0` rather than `1.0.0`. The schema stays below 1.0.0 until its shape settles, so a breaking change is a minor release.

## [Unreleased]

### Changed

- **The sidecar copies and the skills pin are at Knowledge Trust Ladder [v0.73.0](https://github.com/noelmcloughlin/knowledge-trust-ladder/compare/v0.71.0...v0.73.0), which mends the failing daily sync and brings the new website style.**
- **The sidecar copies and the skills pin are at Knowledge Trust Ladder [v0.75.0](https://github.com/noelmcloughlin/knowledge-trust-ladder/compare/v0.73.0...v0.75.0).** The release changed `.github/workflows/knowledge-registrar.yaml`, `.github/workflows/knowledge-librarian.yaml`, `.github/workflows/knowledge-release.yaml`, `.github/workflows/knowledge-sync.yaml`, `.lokf/scripts/knowledge-conventions.sh`, `.lokf/scripts/knowledge-conventions.py`, `.lokf/scripts/knowledge-preflight.sh`, `.lokf/scripts/knowledge-apply.py`, `.lokf/scripts/knowledge-report.sh`, `.lokf/scripts/knowledge-sync.sh`, `.lokf/justfile`, `website/assets/css/site.css`, `website/assets/js/site.js`, `website/content/browse/_content.gotmpl`, `website/hugo.toml`, `website/layouts/_partials/icon.html`, `website/layouts/_partials/nav-key.html`, `website/layouts/_partials/pager.html`, `website/layouts/_partials/sidebar.html`, `website/layouts/_partials/vendor.html`, `website/layouts/baseof.html`, `website/layouts/browse/section.html`, `website/layouts/home.html`, `website/layouts/home.llms.txt`, `website/pyproject.toml`, `website/scripts/prepare.sh`, `website/scripts/vendor.sh`, `website/uv.lock`, `.github/workflows/knowledge-website.yaml`, `website/assets/js/browse-worker.js`, `website/assets/js/browse.js`, `website/layouts/_partials/browse-classes.html`, `website/layouts/_partials/browse-named.html`, `website/layouts/_partials/quick-start.html`, `website/layouts/browse/page.html` and `website/scripts/data-db.py` here.
- **The sidecar copies and the skills pin are at Knowledge Trust Ladder [v0.76.0](https://github.com/noelmcloughlin/knowledge-trust-ladder/compare/v0.75.0...v0.76.0).** The release changed `.lokf/scripts/knowledge-preflight.sh`, `.lokf/scripts/knowledge-sync.sh`, `website/.gitignore`, `website/hugo.toml`, `website/layouts/_markup/render-codeblock-mermaid.html`, `website/layouts/_partials/vendor.html`, `website/scripts/build.sh`, `website/scripts/prepare.sh`, `website/scripts/vendor.sh` and `.github/workflows/knowledge-website.yaml` here.
- **The sidecar copies and the skills pin are at Knowledge Trust Ladder [v0.77.0](https://github.com/noelmcloughlin/knowledge-trust-ladder/compare/v0.76.0...v0.77.0).** The release changed `.github/workflows/knowledge-librarian.yaml`, `.github/PULL_REQUEST_TEMPLATE/knowledge-sync.md`, `.lokf/scripts/knowledge-preflight.sh` and `.lokf/scripts/knowledge-sync.sh` here. The sync also wrote the template over a local edit of `.github/workflows/knowledge-website.yaml`.

## [0.3.3] - 2026-11-30

### Changed

- **The sidecar copies and the skills pin are at Knowledge Trust Ladder [v0.71.0](https://github.com/noelmcloughlin/knowledge-trust-ladder/compare/v0.66.0...v0.71.0).** The sync also brings the release's workflows, which a scheduled sync holds for a person.

### Fixed

- **An upstream-watch report too long for an issue is cut below GitHub's limit, and the whole report goes on the run's summary page.**

## [0.3.2] - 2026-11-16

### Fixed

- **Each GitHub release carries its changelog section as its body**: semantic-release asks for the notes again after the changelog commit, and `changelog-release.mjs notes` now answers with the promoted section instead of the empty Unreleased one.

## [0.3.1] - 2026-11-16

### Changed

- **The release tools are in `.release/`**, outside `.github/`, where Dependabot's pull requests for them were refused.

## [0.3.0] - 2026-11-15

### Added

- **`scorecard.yml` publishes this repository's OpenSSF Scorecard.**

### Changed

- **The knowledge website is built with Hugo from the ktl-website templates**, set by `website/site.toml`, in place of the Astro site.
- **The bundle's sidecar and the website's tools require Python 3.11 or later**, as KTL's templates do.

### Fixed

- **Dependabot no longer opens pull requests on FINOS's tree.** It had opened one to update FINOS's `fast-xml-parser` and `openapi-sampler` in `engine-rest/docs`, which could only fail the test that holds FINOS's files to the merged commit. `.github/dependabot.yml` now ignores every dependency in FINOS's two npm folders and in every Maven folder, all of which are FINOS's, and two tests hold those entries, and the github-actions entry's exclusions, to FINOS's tree.

### Security

- **The sidecar copies are at Knowledge Trust Ladder [v0.66.0](https://github.com/noelmcloughlin/knowledge-trust-ladder/blob/v0.66.0/CHANGELOG.md), and `.lokf/pyproject.toml` pins `ktl==0.66.0`**, which the librarian installs its skill from.

## [0.2.0] - 2026-11-07

### Added

- **The schema as RDF Turtle and the merged schema**, in `project/rdf/` and `project/linkml/`, from `just gen-rdf` and `just gen-merged-schema`.

## [0.1.1] - 2026-11-07

### Fixed

- **The knowledge bundle's revision pins name commits on `main`.** The rebase merge of #5 left 25 concepts naming the branch's commits, so the knowledge release failed and 0.1.0 has no bundle or schema attached. Each now names its commit's rebased copy on `main`, which holds its cited files unchanged. This release carries the assets.

## [0.1.0] - 2026-11-07

### Added

- **A schema of Fluxnova 3.1.1.** It has one class per table of the engine's database, from its H2 DDL, with foreign keys as references, unique constraints as unique keys, the columns' defaults, the engine's state values as enums and its integer state codes as bounds. It also has the BPMN 2.0 elements the model API reads, with Fluxnova's extension elements, their XML names and an exact mapping to each element.
- **Two converters that write every module from FINOS's tree**, `scripts/fluxnova_to_linkml.py` and `scripts/bpmn_to_linkml.py`, and tests that check each table, column, key, foreign key, default, state code and registered element against the sources, and 175 of FINOS's BPMN files against the schema.
- **A weekly watch** of FINOS's tags and main, against the files the converters read at `v3.1.1` and a list of every file of FINOS's merged commit.
- **`.lokf/schema/fluxnova_bpm_platform.yaml`, the schema's `lokf adapt` copy.** The knowledge release attaches it as `schema-<tag>-fluxnova-bpm-platform.yaml`.
- **The repository's Knowledge Trust Ladder (KTL) knowledge bundle and its sidecar automation**, from the KTL v0.62.0 templates with the lokf floor at 0.9.0, and a knowledge website that replaces the mkdocs site.
- **The governance files**: SECURITY.md, AI_COVENANT.md, NOTICE and the CONTRIBUTING checklist.

### Changed

- **The LinkML project is now in `.linkml/`**, beside FINOS's tree, which is FINOS's main at 6a0bf7f (2026-11-03), unchanged.

### Removed

- **The provenance overlay** under `schema/provenance/`, which modelled workflow and AI provenance that Fluxnova does not state, and its tests.
- **The sixteen SSSOM sets and the overlay that wrote them into the schema.** Fifteen mapped other lmodel schemas to each other, and the sixteenth the provenance overlay; none stated a mapping of Fluxnova's.
- **The MyBatis cross-check**, which counted no discrepancies by construction.
