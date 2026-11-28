# Changelog

Versions of the package `matchbox.health.test.ig.r4`, newest first. See "Versioning" in the [README](README.md).

## 0.3.2 (2026-11-28)

- Dependencies on the latest `hl7.terminology.r4#7.5.0` and `hl7.fhir.uv.extensions.r4#5.4.1`, the versions bundled
  with matchbox-engine since [ahdis/matchbox#701](https://github.com/ahdis/matchbox/pull/701), and listed in
  `sushi-config.yaml`. 0.3.1 depended on `hl7.terminology.r4#7.4.0` and `hl7.fhir.uv.extensions.r4#5.3.0`, the latest
  versions at the time of its build, while matchbox-engine bundled 7.3.0 and 5.3.0, later 5.4.1: the tests of
  Matchbox downloaded the packages from the registry
- `document-compositionC`: `type.coding` is 1..1, as in the 0.3.1 package. The sources of 0.3.1 in this repository
  had it as 0..1
- No other change of the profiles and examples. Built with IG Publisher 3.0.8, which writes the examples to the
  folder `examples` of the package instead of `example`

## 0.3.1 (2026-10-14)

- Document profiles `document-bundleA`, `-bundleB`, `-bundleC` with `document-compositionA`, `-compositionB`,
  `-compositionC` instead of `document-bundle` and `document-composition`
- The package in Matchbox was built with a `document-compositionC` that differs from the committed sources (see 0.3.2)

## 0.3.0 (2026-08-24)

- Document profiles `document-bundle` and `document-composition`
- Rebuilt with `hl7.terminology.r4#7.3.0` and `hl7.fhir.uv.extensions.r4#5.3.0`

## 0.2.0

- Dependency `hl7.fhir.uv.xver-r5.r4#0.1.0` for the R5 extensions in R4 (`encounter-ext-r5`)
