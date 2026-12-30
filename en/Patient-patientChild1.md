This markdown file is for AI - see llms.txt

# patientChild1 - VRIS - Viljatusravi infosüsteem v0.1.0

## Example Patient: patientChild1



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "patientChild1",
  "meta" : {
    "profile" : ["https://fhir.ee/vris/StructureDefinition/ee-vris-patient-child"]
  },
  "language" : "et",
  "extension" : [{
    "url" : "http://hl7.org/fhir/StructureDefinition/patient-birthPlace",
    "valueAddress" : {
      "city" : "Tallinn",
      "country" : "EE"
    }
  }],
  "identifier" : [{
    "system" : "https://fhir.ee/sid/pid/est/ni",
    "value" : "60506120123"
  }],
  "active" : true,
  "name" : [{
    "use" : "official",
    "family" : "Beebi",
    "given" : ["Laps"]
  }],
  "gender" : "female",
  "birthDate" : "2026-05-12",
  "address" : [{
    "use" : "home",
    "text" : "Tallinn, Eesti",
    "city" : "Tallinn",
    "country" : "EE"
  }],
  "link" : [{
    "other" : {
      "reference" : "Patient/patientFemale"
    },
    "type" : "seealso"
  }]
}

```
