Profile: DocumentBundle
Parent: Bundle
Id: document-bundle
Title: "Document Bundle"
Description: "A simple Bundle of type document, with a fixed Composition"
* type = #document
* entry ^slicing.discriminator.type = #profile
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #open
* entry contains Composition 1..1 and Practitioner 0..*
* entry[Composition].resource 1..
* entry[Composition].resource ^type.profile = Canonical(DocumentComposition)
* entry[Practitioner].resource 1..
* entry[Practitioner].resource ^type.profile = Canonical(PractitionerIdentifierRequired)

Profile: DocumentComposition
Parent: Composition
Id: document-composition
Title: "Document Composition"
Description: "A composition with fixed codes as type and category"
* type 1..1
* type.coding 1..1
* type.coding = http://snomed.info/sct#41000179103
* category 1..1
* category.coding 1..1
* category.coding = urn:oid:2.16.756.5.30.1.127.3.10.10#urn:che:epr:ch-vacd:immunization-administration:2022