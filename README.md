# Matchbox Test Implementation Guide

`matchbox.health.test.ig.r4` is a small FHIR R4 implementation guide for the tests of
[Matchbox](https://github.com/ahdis/matchbox). The tests of matchbox-engine and matchbox-server use it when they need
profiles, examples or a package to load. That way they don't depend on the content of a real IG.

- Package: `matchbox.health.test.ig.r4`, current version 0.3.2 (see the [changelog](CHANGELOG.md))
- Canonical: `http://matchbox.health/ig/test/r4`
- FHIR version: 4.0.1
- Dependencies: `hl7.terminology.r4#7.5.0`, `hl7.fhir.uv.extensions.r4#5.4.1` and `hl7.fhir.uv.xver-r5.r4#0.1.0` (the
  R5 extensions for R4), all three in their latest version, which is also the version bundled with matchbox-engine
  (see [Dependencies](#dependencies))
- Not published: the package is only used from the test resources of Matchbox

## Content

The sources are FSH files in `input/fsh/`.

| Resource | Source | Used for |
|---|---|---|
| Profile `practitioner-identifier-required` | `profiles/Practitioner.fsh` | Practitioner that requires an identifier |
| Profile `practitioner-identifier-version-different-then-ig` | `profiles/Practitioner.fsh` | Profile with a version that differs from the version of the IG |
| Profile `encounter-ext-r5` | `profiles/Encounter.fsh` | Encounter with R5 extensions in R4 (cross-version extensions) |
| Profiles `document-bundleA`, `-bundleB`, `-bundleC` and `document-compositionA`, `-compositionB`, `-compositionC` | `profiles/Document.fsh` | Document Bundles with a Composition that fixes the type and, for A and C, a category coding (optional in C) |
| Examples `PractitionerWithIdentifier`, `EncounterExtR5`, `RelatedPersonWithCitizenship` | `examples/` | Valid instances of the profiles |
| TestScripts | `examples/TestScript.fsh`, `profiles/TestScript.fsh` | Validation test cases |

## Where Matchbox uses the package

The package (`output/package.tgz` of the build) is copied to the Matchbox repository as
`matchbox.health.test.ig.r4-<version>.tgz`:

- `matchbox-server/src/test/resources/`: loaded in `application-test-r4.yaml`, used by `MatchboxApiR4Test`,
  `GazelleApiR4Test` and `MbInstalledStructureDefinitionIsCurrentTest`
- `matchbox-engine/src/test/resources/`: loaded with `MatchboxEngine.loadPackage(InputStream)`, e.g. by `Issue608Test`

## Dependencies

The test IG and matchbox-engine both use the latest version of `hl7.terminology.r4` and `hl7.fhir.uv.extensions.r4`,
and it has to be the same one: the tests of Matchbox must not download packages from the registry. A dependency of the
test IG that isn't bundled with matchbox-engine in exactly that version is downloaded from packages2.fhir.org when the
test server starts, with its own dependencies, and it changes the number of installed IGs the tests see.

The IG Publisher adds the two packages to every IG in their latest version if the IG doesn't list them. They are
listed in `sushi-config.yaml`, so that a build is reproducible and a new release of a package is a visible change. The
versions bundled with matchbox-engine are `PACKAGE_R4_TERMINOLOGY` and `PACKAGE_R4_UV_EXTENSIONS` in
[`MatchboxEngine.java`](https://github.com/ahdis/matchbox/blob/main/matchbox-engine/src/main/java/ch/ahdis/matchbox/engine/MatchboxEngine.java).
`dist.sh` compares the dependencies of the package with these constants and stops if they differ.

When a new version of one of the two packages is released (the QA report then warns that the dependency isn't the most
recent version; the latest version is the `latest` of `https://packages2.fhir.org/packages/<package>`):

1. In Matchbox, update the bundled package (the `.tgz` files for R4 and R5 in `matchbox-engine/src/main/resources`,
   the constants in `MatchboxEngine.java` and the other references to the old version).
2. Here, raise the dependency and the version in `sushi-config.yaml` and build the new package.
3. Add it to the same pull request of Matchbox with `dist.sh`.

## Versioning

A version of the package is built once, from a commit of this repository:

- Every change of the content or of the dependencies gets a new version in `sushi-config.yaml`, also a rebuild with
  another version of a dependency. A package that is in the Matchbox repository is never replaced by another build
  with the same version.
- Patch version (0.3.1 to 0.3.2) for a rebuild or an update of the dependencies, minor version (0.3.2 to 0.4.0) for new
  or changed profiles and examples.
- Each version has an entry in [CHANGELOG.md](CHANGELOG.md), with the version of the IG Publisher of the build.
- Build the package from committed sources: `dist.sh` stops if the working tree has changes. After the merge, tag the
  commit with `v<version>` (`git tag v0.3.2 && git push origin v0.3.2`).

## Changing the test IG

1. Add what the test needs as FSH in `input/fsh/`.
2. Raise `version` and set `date` in `sushi-config.yaml`, and add the entry to `CHANGELOG.md`.
3. Build the IG (see below) and check `output/qa.html`.
4. Commit, then run `./dist.sh`. It copies `output/package.tgz` to both test resource folders of Matchbox as
   `matchbox.health.test.ig.r4-<version>.tgz` and removes the old versions there. It expects the Matchbox repository
   next to this one, or in `MATCHBOX_DIR` (e.g. a worktree of the pull request).
5. In Matchbox, update the references to the old version (search for `matchbox.health.test.ig.r4`): `Issue608Test`
   and `Issue627Test` of matchbox-engine, `application-test-r4.yaml` (two places) and `Claude.md`. Run the tests that
   use the test IG:

   ```bash
   mvn install -DskipTests -pl matchbox-engine -am
   mvn test -pl matchbox-engine -Dtest='Issue608Test,Issue627Test'
   mvn test -pl matchbox-server -Dtest='MatchboxApiR4Test,GazelleApiR4Test,ItbApiR4Test,MbInstalledStructureDefinitionIsCurrentTest'
   ```

   The server tests need port 8081. Their log must not contain a download from `packages2.fhir.org`, the
   dependencies are reported as `already in context`.
6. Open the pull requests of both repositories, and tag the commit of this one after the merge.

## Building the IG

Needed: Java 17 or later, [SUSHI](https://fshschool.org/docs/sushi/installation/) (`npm install -g fsh-sushi`),
[Jekyll](https://jekyllrb.com/docs/installation/) and the
[IG Publisher](https://github.com/HL7/fhir-ig-publisher/releases/latest/download/publisher.jar) (`publisher.jar`, not
in the repository). The build needs the network: for the template `ch.fhir.ig.template#current`, for the packages that
aren't in `~/.fhir/packages` yet and for the terminology server.

```bash
java -jar publisher.jar -ig ig.ini
```

The IG Publisher runs SUSHI first. The package is written to `output/package.tgz`, and the QA report to
`output/qa.html`. The build folders (`output`, `fsh-generated`, `temp`, `template`, `input-cache`) aren't committed.

The QA report has known errors that don't matter for the tests: the IG parameter `path-image-source` of the template,
the TestScript that refers to a Patient which isn't in the IG, and two broken links.
