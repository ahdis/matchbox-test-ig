Instance: TSPractitionerIdentifierRequiredGood
InstanceOf: TestScript
Usage: #example
* name = "good"
* url = "http://matchbox.health/ig/test/r4/TestScript/TSPractitionerIdentifierRequiredGood"
* status = #draft
* fixture.id = "PractitionerWithIdentifier"
* fixture.autocreate = false
* fixture.autodelete = false
* fixture.resource = Reference(Practitioner/PractitionerWithIdentifier)
* profile.id = "PractitionerIdentifierRequired"
* profile.reference = Canonical(PractitionerIdentifierRequired)
* setup.action.assert.sourceId = "PractitionerWithIdentifierr"
* setup.action.assert.validateProfileId = "PractitionerIdentifierRequired"
* setup.action.assert.warningOnly = false