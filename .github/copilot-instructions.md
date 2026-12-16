# Copilot Instructions for the HL7 EU Imaging IG

## Repository Scope

- This repository contains the HL7 EU Imaging Study Report multi-version IG source and the standalone Health Access API R4 IG.
- `ig-src/` is the single source of truth for the Imaging R4/R5 content. Do not manually edit generated outputs under `igs/imaging-r4/` or `igs/imaging-r5/` unless explicitly asked.
- The API IG is a separate static R4 project authored under `ig-api/input/`; it does not use the Imaging preprocessing pipeline.
- Treat `ig-api/fsh-generated/`, `ig-api/output/`, `ig-api/temp/`, and `ig-api/input-cache/` as generated or cached content.
- Treat IG Publisher orchestration and helper files, including `_genonce.sh`, `_updatePublisher.sh`, and their wrappers, as protected build infrastructure. Do not edit them or accept build/setup side effects to them unless explicitly requested.

## Start Here

- Read `README.md` and the applicable `.github/instructions/*.instructions.md`.
- For multi-version work, follow `.github/agents/fhir-imaging-multiversion.agent.md` together with the applicable instructions; the agent owns task execution steps, while the instructions own authoring and safety requirements.
- Use the repository's existing build workflows. Do not assume Publisher update or `_genonce.sh` scripts are at the repository root; follow the selected project's documented working directory.
- For Publisher setup or builds, inspect protected helper files before and after the operation. Preserve pre-existing changes and restore only changes proven to have been introduced by that operation. If attribution is unclear, stop and ask.

## Working Rules

- Keep changes minimal and scoped to the request.
- Make lasting Imaging content changes in `ig-src/`, then use the repository preprocessing workflow to update the generated version directories.
- Keep the Imaging R4/R5 source and build flow separate from the static R4 API IG.
- If a skill or task requires a check that cannot run, report exactly what is missing and why; do not claim an unverified result.
