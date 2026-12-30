This markdown file is for AI - see llms.txt

# patientDonorMale - VRIS - Viljatusravi infosüsteem v0.1.0

## Example Patient: patientDonorMale



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "patientDonorMale",
  "meta" : {
    "profile" : ["https://fhir.ee/vris/StructureDefinition/ee-vris-donor"]
  },
  "language" : "et",
  "extension" : [{
    "url" : "https://fhir.ee/vris/StructureDefinition/ee-vris-role",
    "valueCodeableConcept" : {
      "coding" : [{
        "system" : "http://snomed.info/sct",
        "code" : "TODO",
        "display" : "Non-partner donor"
      }]
    }
  },
  {
    "url" : "http://hl7.org/fhir/StructureDefinition/patient-birthPlace",
    "valueAddress" : {
      "city" : "Tartu",
      "country" : "EE"
    }
  },
  {
    "extension" : [{
      "url" : "code",
      "valueCodeableConcept" : {
        "coding" : [{
          "system" : "urn:iso:std:iso:3166",
          "code" : "EE",
          "display" : "Estonia"
        }]
      }
    }],
    "url" : "http://hl7.org/fhir/StructureDefinition/patient-nationality"
  }],
  "identifier" : [{
    "type" : {
      "coding" : [{
        "code" : "DR"
      }]
    },
    "system" : "https://fhir.ee/sid/pid/est/ni",
    "value" : "38301105216"
  },
  {
    "system" : "https://fhir.ee/sid/pid/est/ppn",
    "value" : "K0307337",
    "period" : {
      "end" : "2023-12-28"
    },
    "assigner" : {
      "display" : "Estonian Police and Board Agency"
    }
  }],
  "active" : true,
  "name" : [{
    "use" : "official",
    "family" : "Mister",
    "given" : ["Ygrek"]
  }],
  "gender" : "male",
  "birthDate" : "1983-01-11",
  "_birthDate" : {
    "extension" : [{
      "url" : "https://fhir.ee/base/StructureDefinition/ee-patient-age",
      "valueAge" : {
        "value" : 42,
        "unit" : "a",
        "system" : "http://unitsofmeasure.org",
        "code" : "a"
      }
    }]
  },
  "address" : [{
    "use" : "home",
    "country" : "EE"
  }]
}

```
