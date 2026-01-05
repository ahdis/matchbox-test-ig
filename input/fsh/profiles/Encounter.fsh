Profile: EncounterExtR5
Parent: Encounter
Id: encounter-ext-r5
Title: "Encounter"
Description: "Encounter with extensions for R5 implementation"
* extension ^slicing.discriminator.type = #value
* extension ^slicing.discriminator.path = "url"
* extension ^slicing.rules = #open
* extension contains
    $encounter-r5-plannedStartDate named plannedStartDate 1..1 and
    $encounter-r5-plannedEndDate named plannedEndDate 1..1