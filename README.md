# README

This repository holds the source files for the HL7-eu imaging report IG. More information on the IG, meeting minutes and telco details can be found on 
[HL7 confluence](https://confluence.hl7.org/spaces/HEU/pages/248712142/Imaging+Study+Report+Project+Edition+1). 

The current builds of the implementation guide can be found at the following URLs:

* [HL7 Europe Imaging Study Report R4](https://build.fhir.org/ig/hl7-eu/imaging-r4/en/)
* [HL7 Europe Imaging Study Report R5](https://build.fhir.org/ig/hl7-eu/imaging-r5/en/)

Feedback on the specification is tracked using [HL7 Jira](https://docs.google.com/document/d/1zp_5O0HgfMPF3Ug-w_7AJCVXeibjiB9l/edit?usp=drive_link&ouid=113157828813462633672&rtpof=true&sd=true).


## Multi-version approach

This repository contains the source files to build and deploy a multi-FHIR version of the HL7 EU Imaging Studies EHDS Implementation Guide.

```text
┌───────────────────────────┐                 
│                           │     ┌──────────────────────────────┐ 
│ github.com/hl7eu/imaging  ┼─────► github.com/hl7eu/imaging-r4  │ 
│                           │     └──────────────────────────────┘ 
└────────────┬──────────────┘               
             │                    ┌──────────────────────────────┐
             ├────────────────────► github.com/hl7eu/imaging-r5  │
             │                    └──────────────────────────────┘
             │                    ┌──────────────────────────────┐
             └────────────────────► github.com/hl7eu/imaging-api │
                                  └──────────────────────────────┘
```

The content of this repository is processed and generates the content of the imaging-r4 and imaging-r5 repositories. The content of these repositories is not edited directly but generated based on the content of this repository. The standalone R4 API guide (imaging-api) is authored in `ig-api/` and copied unchanged, without preprocessing.

This approach has been chosen as it allows both versions of the specification to be generated from a single codebase and still allows the R4 and R5 versions to be build using the FHIR autobuilder.

Structure of this repository
- The IG source files are located in the `ig-src` directory.
- Run `./_preprocessgenerate.sh` to generate FHIR-version-specific IGs under the `igs/imaging-<rx>` directory, where the <rx> will be replaced with FHIR version.
- The `./_preprocessgenerate.sh` process uses **Liquid tags** to insert version-specific content from the source files into the appropriate folders.
- The repository also has a mock FHIR-IG that contains one page that forwards to the imaging-r5 version of the specification. This ensures that people that have older versions of the IG are still seeing the current build.

The versions in the igs/imaging-r4 and igs/imaging-r5 directory can be used to check the R4 and R5 versions during editing.

Once changes are checked and committed, run `bash ./_commitToMainRepos.sh`. This
commits and pushes each child repository on the same branch as this source
repository:

| Source | Child repository | Local checkout |
|---|---|---|
| `igs/imaging-r4/` | [hl7-eu/imaging-r4](https://github.com/hl7-eu/imaging-r4) | `subigs/imaging-r4/` |
| `igs/imaging-r5/` | [hl7-eu/imaging-r5](https://github.com/hl7-eu/imaging-r5) | `subigs/imaging-r5/` |
| `ig-api/` | [hl7-eu/imaging-api](https://github.com/hl7-eu/imaging-api) | `subigs/imaging-api/` |

The API is a standalone, static **FHIR R4** project, not a preprocessing target.
Keep editing its source under `ig-api/` in this repository, not in the child
repository. Build it with `bash ig-api/_build-and-fingerprint.sh` (provision the
Publisher with `bash ig-api/_updatePublisher.sh -y` if needed). This project-owned
wrapper calls the Publisher-managed `_genonce.sh`, validates fresh build outputs,
and records an ignored source fingerprint. Publisher updates may replace
`_genonce.sh`, but do not replace the wrapper.

Before synchronization, `_commitToMainRepos.sh` checks each target's Publisher
`dateISO8601` timestamp in `output/qa.json` against authoring file and directory
modification times (`ig-src/` for R4/R5; `ig-api/input/`, `ig-api/ig-template/`
and relevant API root configuration for API). Any authoring change or deletion
after the build started requires rebuilding. `ig-src/oids.liquid.ini` is
excluded because `scripts/syncOidsIni.sh` rewrites it after each build with that
build's OID assignments. This check relies on filesystem
modification times; preserving old times while replacing source files can hide
a change. Existing unrelated QA issues do not prevent a completed Publisher
build from being synchronized.

Useful modes:

```sh
# Commit and push only Imaging R4/R5; do not check or synchronize API.
bash ./_commitToMainRepos.sh --imaging-only
# Prepare Imaging R4/R5 local commits without pushing.
bash ./_commitToMainRepos.sh --imaging-only --no-push
# Prepare API-only local commits for review; do not push any child.
bash ./_commitToMainRepos.sh --api-only --no-push
# Commit and push only API content after reviewing its destination/branch.
bash ./_commitToMainRepos.sh --api-only
```

`--imaging-only` and `--api-only` are mutually exclusive. Without either option,
all available targets are synchronized.

Child repositories must be clean, have the expected GitHub origin and
non-diverged branches. New branches start from the destination's default-branch
history. Synchronization never force-pushes; a rerun also retries an already
committed but unpushed update. Multi-repository pushes are not atomic: if a push
fails, inspect the reported completed targets before retrying.

Run the isolated Git regression tests with
`bash scripts/test-child-repo-sync.sh`; these use temporary local remotes, not
production GitHub repositories.

### Automated validation and deployment (GitHub Actions)

- `.github/workflows/validate.yml` runs `_preProcessAndCheckAll.sh` on pushes to
  `master` and on pull requests. It builds Imaging R4, Imaging R5 and the
  standalone API R4 guide.
- `.github/workflows/deploy-to-repos.yml` runs on pushes (except the
  `1.0.0-ballot` branch) and on manual dispatch. It validates R4, R5 and the API
  guide (`validate-r4`, `validate-r5`, `validate-api`), then deploys to the child
  repositories on the same branch name (`deploy-r4`, `deploy-r5`, `deploy-api`).
  `deploy-api` needs all three validations and uses the same export rules and
  license check as `_commitToMainRepos.sh`.
- The deploy jobs need a `DEPLOY_TOKEN` repository secret (a personal access
  token with write access to the child repositories). Optional repository
  variables `R4_REPO_URL`, `R5_REPO_URL` and `API_REPO_URL` override the target
  repositories. See [.github/workflows/README.md](.github/workflows/README.md)
  for setup details.

## Multi-version process

Each target version is specified in the `_preprocessgenerate.sh` script in the `versions` variable. For each element in the array the script will:

1. Clean the target directory of existing content.
2. Copy relevant content from the `ig-src` directory to the target directory
3. Run liquid on each file in the target directory which is named `*.liquid.*`. The liquid file will be removed and replaced with a file that does not have liquid in its name.
4. The variables used in the liquid process are defined in the `context-<Rx>.json` files.

The main files on which this process is typically used are `sushi-config.yaml`, `ig.ini` and `fsh` files. FHIR release specific pages are generated using the standard variables made available by the IG-publisher, mainly `site.data.fhir.version`.

## Multi-FHIR shorthand files

Using the variables defined in the context files FHIR version variations can be added in multiple ways. The two main approaches are shown below.

The first pattern uses the  `{% if isR4 % }` and `{% endif}` statements as is depicted in the example below.

```text
* status = #final
{% if isR5 % }
* version = "1.0.0" // invented - not there in the report
{% endif}
{% if isR4 % }
* extension[version].valueString = "1.0.0"
{% endif}
```

In the R4 version of the shorthand file on the R4 part will be present, the R5 version will only hand the R5 alternative.

This approach has the advantage that the identation remains in place but the disadvantage that the line numbers change. An alternative approach is illustrated below.

```text
* status = #final
{%R5%}* version = "1.0.0" // invented - not there in the report
{%R4%}* extension[version].valueString = "1.0.0"
{% endif}
```

In the R4 version, `{%R4%}` will be replaced by "" and `{%R4%}` by "//R5". In the R5 version `{%R4%}` will be replaced by "//R4" and `{%R4%}` by "".
The different sections are clearly marked and the line numbering is not compromised at the expense of loosing indent alignment. 

## Compiling Content

1. From the root directory, run:
   ```sh
   ./_preprocessMultiVersion.sh
   ```
2. The compiled IGs will be found in the `igs/r4` and `igs/r5` directories.
3. Run `./_updatePublisher.sh` and then `./_genonce.sh` to build each IG.
4. The standalone API guide is not generated by preprocessing: build it with `bash ig-api/_build-and-fingerprint.sh` (after `bash ig-api/_updatePublisher.sh -y` if needed).

## OIDs

Each IG package has a root OID assigned by HL7 Europe. The root is set with `auto-oid-root` in `ig-src/sushi-config.liquid.yaml`:

| Package | Root OID |
|---|---|
| `hl7.fhir.eu.imaging` (R4) | `2.16.840.1.113883.2.51.22.10` |
| `hl7.fhir.eu.imaging-r5` (R5) | `2.16.840.1.113883.2.51.22.12` |

The IG Publisher assigns an OID under that root to each canonical resource. It records the assignments in `igs/imaging-r4/oids.ini` and `igs/imaging-r5/oids.ini`. Those files are regenerated during preprocessing from `ig-src/oids.liquid.ini`, which holds one block per version and must be committed.

`_preProcessAndCheckAll.sh` copies new assignments back with `./scripts/syncOidsIni.sh`. If you build with `_genonce.sh` directly, run `./scripts/syncOidsIni.sh` yourself afterwards. Commit `ig-src/oids.liquid.ini` whenever resources are added or their ids change, so that published OIDs stay stable.
