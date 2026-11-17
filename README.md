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
repository. Build it with `bash ig-api/_genonce.sh` (provision the Publisher with
`bash ig-api/_updatePublisher.sh -y` if needed). A successful build records an
ignored source fingerprint; any authoring change or deletion requires rebuilding
before synchronization. Existing unrelated QA issues do not prevent a completed
Publisher build from being synchronized.

Useful modes:

```sh
# Prepare API-only local commits for review; do not push any child.
bash ./_commitToMainRepos.sh --api-only --no-push
# Commit and push only API content after reviewing its destination/branch.
bash ./_commitToMainRepos.sh --api-only
```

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
4. The standalone API guide is not generated by preprocessing: build it directly with `bash ig-api/_genonce.sh` (after `bash ig-api/_updatePublisher.sh -y` if needed).

## Profile test cases

Use IG Publisher profile test cases to verify both valid and intentionally
invalid resources. Keep invalid fixtures out of normal `Usage: #example`
resources; Publisher runs these tests separately during the IG build.

- Store test control JSON and fixture resources in
  `ig-src/input/tests/profiles/`. The control file is
  `profile-test-cases.liquid.json` so version-specific profile canonicals can
  be selected during preprocessing. Use `*.liquid.json` for fixtures whose
  resource shape differs between FHIR versions.
- Register the processed control file under `profile-test-cases` in
  `ig-src/sushi-config.liquid.yaml`. The path is relative to the generated IG
  root; input files therefore use an `input/` prefix.
- Each test names its profile URL, fixture `source`, `description`, and
  expected `valid` result. Use `"valid": false` for an expected-invalid
  fixture. Add an `outcome` pattern for the expected validation issue so the
  test cannot pass because of an unrelated error.
- Run `./_preProcessAndCheckAll.sh` to execute the cases for R4 and R5.
  Publisher writes actual outcomes to a `.out.json` file beside the test
  control file in each generated IG; inspect it when authoring or diagnosing
  the expected `OperationOutcome`.

See the [FHIR IG Guidance on profile test cases](https://build.fhir.org/ig/FHIR/ig-guidance/profile-test-cases.html)
for the control-file format and expected-outcome matching.

## OIDs

Each IG package has a root OID assigned by HL7 Europe. The root is set with `auto-oid-root` in `ig-src/sushi-config.liquid.yaml`:

| Package | Root OID |
|---|---|
| `hl7.fhir.eu.imaging` (R4) | `2.16.840.1.113883.2.51.22.10` |
| `hl7.fhir.eu.imaging-r5` (R5) | `2.16.840.1.113883.2.51.22.12` |

The IG Publisher assigns an OID under that root to each canonical resource. It records the assignments in `igs/imaging-r4/oids.ini` and `igs/imaging-r5/oids.ini`. Those files are regenerated during preprocessing from `ig-src/oids.liquid.ini`, which holds one block per version and must be committed.

`_preProcessAndCheckAll.sh` copies new assignments back with `./scripts/syncOidsIni.sh`. If you build with `_genonce.sh` directly, run `./scripts/syncOidsIni.sh` yourself afterwards. Commit `ig-src/oids.liquid.ini` whenever resources are added or their ids change, so that published OIDs stay stable.
