// "A" is a document Bundle with a fixed Composition.type and Composition.category codings
Profile: DocumentBundleA
Parent: Bundle
Id: document-bundleA
Title: "Document Bundle A"
Description: "A simple Bundle of type document, with a fixed Composition"
* type = #document
* entry ^slicing.discriminator.type = #profile
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #open
* entry contains Composition 1..1 and Practitioner 0..*
* entry[Composition].resource 1..
* entry[Composition].resource ^type.profile = Canonical(DocumentCompositionA)
* entry[Practitioner].resource 1..
* entry[Practitioner].resource ^type.profile = Canonical(PractitionerIdentifierRequired)

Profile: DocumentCompositionA
Parent: Composition
Id: document-compositionA
Title: "Document Composition A"
Description: "A composition with fixed codes as type and category"
* type.coding 1..1
* type.coding = http://snomed.info/sct#41000179103
* category 1..1
* category.coding 1..1
* category.coding = urn:oid:2.16.756.5.30.1.127.3.10.10#urn:che:epr:ch-vacd:immunization-administration:2022

// "B" is a document Bundle with a fixed Composition.type coding, but no fixed Composition.category
Profile: DocumentBundleB
Parent: Bundle
Id: document-bundleB
Title: "Document Bundle B"
Description: "A simple Bundle of type document, with a fixed Composition"
* type = #document
* entry ^slicing.discriminator.type = #profile
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #open
// A bit of variation in the slice definition order
* entry contains Practitioner 0..* and Composition 1..1
* entry[Practitioner].resource 1..
* entry[Practitioner].resource ^type.profile = Canonical(PractitionerIdentifierRequired)
* entry[Composition].resource 1..
* entry[Composition].resource ^type.profile = Canonical(DocumentCompositionB)

Profile: DocumentCompositionB
Parent: Composition
Id: document-compositionB
Title: "Document Composition B"
Description: "A composition with a fixed type coding"
* type.coding 1..1
* type.coding = http://snomed.info/sct#761938008

// "C" is a document Bundle with a fixed Composition.type coding and a fixed but optional Composition.category coding
Profile: DocumentBundleC
Parent: Bundle
Id: document-bundleC
Title: "Document Bundle C"
Description: "A simple Bundle of type document, with a fixed Composition"
* type = #document
* entry ^slicing.discriminator.type = #profile
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.rules = #open
// A bit of variation in the slice definition order
* entry contains Practitioner 0..* and Composition 1..1
* entry[Practitioner].resource 1..
* entry[Practitioner].resource ^type.profile = Canonical(PractitionerIdentifierRequired)
* entry[Composition].resource 1..
* entry[Composition].resource ^type.profile = Canonical(DocumentCompositionC)

Profile: DocumentCompositionC
Parent: Composition
Id: document-compositionC
Title: "Document Composition C"
Description: "A composition with a fixed type coding and a fixed, optional category coding"
* type.coding 1..1
* type.coding = http://snomed.info/sct#761931002
// We keep category and category.coding 0..1 (optional)
* category.coding = urn:oid:2.16.756.5.30.1.127.3.10.10#urn:che:epr:ch-vacd:vaccination-record:2022