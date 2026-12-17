Extension: ExtensionEEVRISRole
Id: ee-vris-role
Title: "Role in infertility treatment"
Description: "Extension for the role of donor/recipient of biological material or role in treatment cycle. (ee Sperma/munaraku doonori/retsipiendi roll (viljatusravi saav naine, mittepartnerannetaja, partner, anonüümne, säilitaja jne).)"
* ^context[0].type = #element
* ^context[=].expression = "BiologicallyDerivedProduct"
* ^context[+].type = #element
* ^context[=].expression = "Patient"
* ^context[+].type = #element
* ^context[=].expression = "EpisodeOfCare"
* . ^short = ""
* . ^definition = "(ee Doonori/retsipiendi roll)."
* ^url = "https://fhir.ee/vris/StructureDefinition/ee-vris-role"
//* ^version = "1.0.0"
* . 0..1
* . ^short = "Role of donor/recipient. (ee Doonori/retsipiendi roll LOENDIST.)"
* value[x] 1..1
* value[x] only CodeableConcept