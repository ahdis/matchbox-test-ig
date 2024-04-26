Profile: PractitionerIdentifierRequired
Parent: Practitioner
Id: practitioner-identifier-required
Title: "Practitioner with a required identifier"
Description: "Practitioner with a required identifier"
* identifier 1..


Profile: PractitionerIdentifierVersionDifferentThenIG
Parent: Practitioner
Id: practitioner-identifier-version-different-then-ig
Title: "Practitioner with a required identifier (different version then IG)"
Description: "Practitioner with a required identifier (different version then IG)"
* ^version = "9.9.9"
* identifier 1..