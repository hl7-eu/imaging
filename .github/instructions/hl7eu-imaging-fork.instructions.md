---
description: Source, generated-output, FSH, diagram, API, and protected-build rules for the standalone HL7 EU Imaging fork.
applyTo: "**"
---

- Edit Imaging content in `ig-src/` whenever possible; treat files under `ig-src/input/fsh/` as FHIR Shorthand (FSH) source.
- Treat `igs/imaging-r4/` and `igs/imaging-r5/` as generated output. SUSHI results are stored under their `fsh-generated/` directories.
- For FSH language questions, refer to [Language Reference - FHIR Shorthand v3.0.0](https://build.fhir.org/ig/HL7/fhir-shorthand/reference,md).
- Prefer the repository's build scripts from this fork root in this order:
  1. `./_preprocessMultiVersion.sh`
  2. `./_preProcessAndCheckAll.sh`
- Use version-targeted Publisher commands only when required by the relevant workflow; consult `README.md` and the applicable skill for the correct working directory. Do not assume Publisher helpers are present at the fork root.
- Treat IG Publisher orchestration/helper files, including `_genonce.sh`, `_updatePublisher.sh`, and build wrappers, as protected infrastructure. Do not edit these files or accept build/setup side effects to them unless explicitly requested.
- In particular, never edit or allow build/setup tools to change `ig-api/_genonce.sh`. Inspect protected helpers before and after each Publisher build/setup, preserve pre-existing changes, and restore only changes proven to have been introduced by that run. If attribution is unclear, stop and ask.
- The standalone `ig-api/` is a separate FHIR R4-only project. Its source is under `ig-api/input/`; do not run `_preprocessMultiVersion.sh` for it. Treat `ig-api/fsh-generated/`, `ig-api/output/`, `ig-api/temp/`, and `ig-api/input-cache/` as generated/cache content.
- Keep edits minimal and scoped to the request.
- For Liquid-rendered R4/R5 FSH examples, do not append `R4` or `R5` to `Instance:` ids solely for version separation; prefer the same logical example id across versions when modeling the same real-world example.

## Diagrams in Pages

- Diagrams embedded in narrative pages must scale down to the text-column width when wider than it. Diagrams that are narrower keep their natural size and are never scaled up.
- The global rule lives in `ig-src/ig-template/content/assets/css/hl7eu.css` (`figure.diagram svg, div.diagram svg { max-width: 100% !important; height: auto !important; }`). Do not add page-local `<style>` blocks or fixed widths for diagrams.
- Wrap every included SVG diagram in a container with the `diagram` class:
  - Plain `.md` pages: `<figure class="diagram">{% include name.svg %}<figcaption>…</figcaption></figure>`
  - `.liquid.md` pages: `<div class="diagram">{% raw %}{% include name.svg %}{% endraw %}</div>`
- PlantUML sources live in `ig-src/input/images-source/`. If a diagram becomes unreadable when scaled to the text width, split it into smaller diagrams rather than enlarging it.
