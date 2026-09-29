# Matchbox Test Implementation Guide

`matchbox.health.test.ig.r4` is a small FHIR R4 implementation guide for the tests of
[Matchbox](https://github.com/ahdis/matchbox). The tests of matchbox-engine and matchbox-server use it when they need
profiles, examples or a package to load. That way they don't depend on the content of a real IG.

- Package: `matchbox.health.test.ig.r4`, current version 0.3.0
- Canonical: `http://matchbox.health/ig/test/r4`
- FHIR version: 4.0.1
- Dependencies: `hl7.fhir.uv.xver-r5.r4#0.1.0` (the R5 extensions for R4)
- Not published: the package is only used from the test resources of Matchbox

## Content

The sources are FSH files in `input/fsh/`.

| Resource | Source | Used for |
|---|---|---|
| Profile `practitioner-identifier-required` | `profiles/Practitioner.fsh` | Practitioner that requires an identifier |
| Profile `practitioner-identifier-version-different-then-ig` | `profiles/Practitioner.fsh` | Profile with a version that differs from the version of the IG |
| Profile `encounter-ext-r5` | `profiles/Encounter.fsh` | Encounter with R5 extensions in R4 (cross-version extensions) |
| Profiles `document-bundle`, `document-composition` | `profiles/Document.fsh` | Document Bundle with a fixed Composition |
| Examples `PractitionerWithIdentifier`, `EncounterExtR5`, `RelatedPersonWithCitizenship` | `examples/` | Valid instances of the profiles |
| TestScripts | `examples/TestScript.fsh`, `profiles/TestScript.fsh` | Validation test cases |

## Where Matchbox uses the package

The package (`output/package.tgz` of the build) is copied to the Matchbox repository as
`matchbox.health.test.ig.r4-<version>.tgz`:

- `matchbox-server/src/test/resources/`: loaded in `application-test-r4.yaml`, used by `MatchboxApiR4Test`,
  `GazelleApiR4Test` and `MbInstalledStructureDefinitionIsCurrentTest`
- `matchbox-engine/src/test/resources/`: loaded with `MatchboxEngine.loadPackage(InputStream)`, e.g. by `Issue608Test`

## Changing the test IG

1. Add what the test needs as FSH in `input/fsh/`.
2. Raise `version` in `sushi-config.yaml`.
3. Build the IG (see below).
4. Run `./dist.sh`. It copies `output/package.tgz` to both test resource folders of Matchbox as
   `matchbox.health.test.ig.r4-<version>.tgz` and removes the old versions there. It expects the Matchbox repository
   next to this one, or in `MATCHBOX_DIR`.
5. In Matchbox, update the references to the old version (search for `matchbox.health.test.ig.r4`), e.g. in
   `application-test-r4.yaml` and in the tests.

## Building the IG

The IG is built with [SUSHI](https://fshschool.org/docs/sushi/installation/) and the
[IG Publisher](https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar) (Java 17 or later):

```bash
java -jar publisher.jar -ig ig.ini
```

The IG Publisher runs SUSHI first. The package is written to `output/package.tgz`, and the QA report to
`output/qa.html`.
