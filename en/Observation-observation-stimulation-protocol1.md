This markdown file is for AI - see llms.txt

# observation-stimulation-protocol1 - VRIS - Viljatusravi infosüsteem v0.1.0

## Example Observation: observation-stimulation-protocol1

Profile: [Observation: EE VRIS Ovarian Stimulation Protocol](StructureDefinition-ee-vris-observation-stimulation-protocol.md)

**identifier**: STIM-2025-0042

**basedOn**: [CarePlan IVF tsükkel #1 Märts 2025](CarePlan-carePlanIvfCycle2025.md)

**status**: Final

**category**: Procedure

**code**: Controlled ovarian stimulation

**subject**: [Leena Lööve (official) Female, DoB: 1983-01-11 ( https://fhir.ee/sid/pid/est/ni#38301105216)](Patient-patientFemale.md)

**effective**: 2025-03-15 09:30:00+0200

**performer**: [Toktor Arst (https://fhir.ee/sid/pid/est/ni#38201010015) at Nova Vita Kliinik AS (https://fhir.ee/sid/org/est/br#10285009) (https://fhir.ee/sid/pro/est/pho#D99876)](PractitionerRole-practitionerrole-doctor.md)

**note**: By PractitionerRole/practitionerrole-doctor @2025-03-15 09:45:00+0200

> 

Antagonistprotokoll. Luteaalfaasi toetuse andmed puuduvad, patsient jätkas ravi teises asutuses.


> **component****code**: ovarian-stimulation**value**: true

> **component****code**: pre-stimulation-treatment**value**: true

> **component****code**: pre-stimulation-treatment-method**value**: Estradiol

> **component****code**: lh-suppression**value**: true

> **component****code**: lh-suppression-method**value**: Gonadotropin releasing hormone receptor antagonist

> **component****code**: lh-suppression-method**value**: Triptorelin

> **component****code**: gonadotropin-use**value**: Follitropin alfa

> **component****code**: final-oocyte-maturation-trigger**value**: true

> **component****code**: final-oocyte-maturation-trigger-method**value**: Human chorionic gonadotropin

> **component****code**: luteal-phase-support**dataAbsentReason**: Asked But Unknown

> **component****code**: previous-treatment-continued-until**dataAbsentReason**: Unknown



## Resource Content

```json
{
  "resourceType" : "Observation",
  "id" : "observation-stimulation-protocol1",
  "meta" : {
    "profile" : ["https://fhir.ee/vris/StructureDefinition/ee-vris-observation-stimulation-protocol"]
  },
  "identifier" : [{
    "value" : "STIM-2025-0042"
  }],
  "basedOn" : [{
    "reference" : "CarePlan/carePlanIvfCycle2025"
  }],
  "status" : "final",
  "category" : [{
    "coding" : [{
      "system" : "http://terminology.hl7.org/CodeSystem/observation-category",
      "code" : "procedure",
      "display" : "Procedure"
    }]
  }],
  "code" : {
    "coding" : [{
      "system" : "http://snomed.info/sct",
      "code" : "732970000",
      "display" : "Controlled ovarian stimulation"
    }]
  },
  "subject" : {
    "reference" : "Patient/patientFemale"
  },
  "effectiveDateTime" : "2025-03-15T09:30:00+02:00",
  "performer" : [{
    "reference" : "PractitionerRole/practitionerrole-doctor"
  }],
  "note" : [{
    "authorReference" : {
      "reference" : "PractitionerRole/practitionerrole-doctor"
    },
    "time" : "2025-03-15T09:45:00+02:00",
    "text" : "Antagonistprotokoll. Luteaalfaasi toetuse andmed puuduvad, patsient jätkas ravi teises asutuses."
  }],
  "component" : [{
    "code" : {
      "coding" : [{
        "system" : "https://fhir.ee/CodeSystem/vris-stimulatsiooni-komponendi-tyyp",
        "code" : "ovarian-stimulation"
      }]
    },
    "valueBoolean" : true
  },
  {
    "code" : {
      "coding" : [{
        "system" : "https://fhir.ee/CodeSystem/vris-stimulatsiooni-komponendi-tyyp",
        "code" : "pre-stimulation-treatment"
      }]
    },
    "valueBoolean" : true
  },
  {
    "code" : {
      "coding" : [{
        "system" : "https://fhir.ee/CodeSystem/vris-stimulatsiooni-komponendi-tyyp",
        "code" : "pre-stimulation-treatment-method"
      }]
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://snomed.info/sct",
        "code" : "126172005",
        "display" : "Estradiol"
      }]
    }
  },
  {
    "code" : {
      "coding" : [{
        "system" : "https://fhir.ee/CodeSystem/vris-stimulatsiooni-komponendi-tyyp",
        "code" : "lh-suppression"
      }]
    },
    "valueBoolean" : true
  },
  {
    "code" : {
      "coding" : [{
        "system" : "https://fhir.ee/CodeSystem/vris-stimulatsiooni-komponendi-tyyp",
        "code" : "lh-suppression-method"
      }]
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://snomed.info/sct",
        "code" : "395962005",
        "display" : "Gonadotropin releasing hormone receptor antagonist"
      }]
    }
  },
  {
    "code" : {
      "coding" : [{
        "system" : "https://fhir.ee/CodeSystem/vris-stimulatsiooni-komponendi-tyyp",
        "code" : "lh-suppression-method"
      }]
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://snomed.info/sct",
        "code" : "395915003",
        "display" : "Triptorelin"
      }]
    }
  },
  {
    "code" : {
      "coding" : [{
        "system" : "https://fhir.ee/CodeSystem/vris-stimulatsiooni-komponendi-tyyp",
        "code" : "gonadotropin-use"
      }]
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://snomed.info/sct",
        "code" : "395862009",
        "display" : "Follitropin alfa"
      }]
    }
  },
  {
    "code" : {
      "coding" : [{
        "system" : "https://fhir.ee/CodeSystem/vris-stimulatsiooni-komponendi-tyyp",
        "code" : "final-oocyte-maturation-trigger"
      }]
    },
    "valueBoolean" : true
  },
  {
    "code" : {
      "coding" : [{
        "system" : "https://fhir.ee/CodeSystem/vris-stimulatsiooni-komponendi-tyyp",
        "code" : "final-oocyte-maturation-trigger-method"
      }]
    },
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://snomed.info/sct",
        "code" : "59433001",
        "display" : "Human chorionic gonadotropin"
      }]
    }
  },
  {
    "code" : {
      "coding" : [{
        "system" : "https://fhir.ee/CodeSystem/vris-stimulatsiooni-komponendi-tyyp",
        "code" : "luteal-phase-support"
      }]
    },
    "dataAbsentReason" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/data-absent-reason",
        "code" : "asked-unknown",
        "display" : "Asked But Unknown"
      }]
    }
  },
  {
    "code" : {
      "coding" : [{
        "system" : "https://fhir.ee/CodeSystem/vris-stimulatsiooni-komponendi-tyyp",
        "code" : "previous-treatment-continued-until"
      }]
    },
    "dataAbsentReason" : {
      "coding" : [{
        "system" : "http://terminology.hl7.org/CodeSystem/data-absent-reason",
        "code" : "unknown",
        "display" : "Unknown"
      }]
    }
  }]
}

```
