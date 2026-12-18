Instance: observation-stimulation-protocol1
InstanceOf: EEVRISObservationStimulationProtocol
Usage: #example
Description: "Example of an ovarian stimulation protocol in an IVF cycle. (ee Munasarjade stimulatsiooni protokoll IVF tsüklis.)"

* meta.profile = "https://fhir.ee/vris/StructureDefinition/ee-vris-observation-stimulation-protocol"
//* meta.source = "https://fhir.ee/vris/source/novavita-his" // (ee Andmeallikas, kui andmed tulevad välisest süsteemist)

//* identifier.system = "https://fhir.ee/sid/obs/novavita"
* identifier.value = "STIM-2025-0042"

* basedOn = Reference(CarePlan/carePlanIvfCycle2025)

* status = #final
* category = $obsCategory#procedure "Procedure"
* code = $sct#732970000 "Controlled ovarian stimulation"
* subject = Reference(Patient/patientFemale)
* effectiveDateTime = "2025-03-15T09:30:00+02:00"
* performer = Reference(PractitionerRole/practitionerrole-doctor)
* component[ovarianStimulation].valueBoolean = true
* component[preStimulationTreatment].valueBoolean = true
* component[preStimulationTreatmentMethod][0].valueCodeableConcept = $sct#126172005 "Estradiol" // TODO kontrolli TermX loendist vris-munasarjade-stimulatsioonieelsed-ravimid
* component[lhSuppression].valueBoolean = true
* component[lhSuppressionMethod][0].valueCodeableConcept = $sct#395962005 "Gonadotropin releasing hormone receptor antagonist" // TODO kontrolli TermX loendist vris-luteiniseeriva-hormooni-supressiooniravimid
* component[lhSuppressionMethod][1].valueCodeableConcept = $sct#395915003 "Triptorelin" // GnRH agonist. TODO kontrolli TermX loendist vris-luteiniseeriva-hormooni-supressiooniravimid
* component[gonadotropinUse][0].valueCodeableConcept = $sct#395862009 "Follitropin alfa" // TODO kontrolli TermX loendist vris-munasarjade-stimulatsiooniravimid
* component[finalOocyteMaturationTrigger].valueBoolean = true
* component[finalOocyteMaturationTriggerMethod][0].valueCodeableConcept = $sct#59433001 "Human chorionic gonadotropin" // TODO kontrolli TermX loendist vris-munarakkude-lopliku-kypsemise-kaivitamise-meetod
* component[lutealPhaseSupport].dataAbsentReason = $dar#asked-unknown "Asked But Unknown"
* component[previousTreatmentContinuedUntil].dataAbsentReason = $dar#unknown "Unknown"

* note.text = "Antagonistprotokoll. Luteaalfaasi toetuse andmed puuduvad, patsient jätkas ravi teises asutuses."
* note.time = "2025-03-15T09:45:00+02:00"
* note.authorReference = Reference(PractitionerRole/practitionerrole-doctor)
