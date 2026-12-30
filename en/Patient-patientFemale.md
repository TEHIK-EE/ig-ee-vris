This markdown file is for AI - see llms.txt

# patientFemale - VRIS - Viljatusravi infosüsteem v0.1.0

## Example Patient: patientFemale



## Resource Content

```json
{
  "resourceType" : "Patient",
  "id" : "patientFemale",
  "meta" : {
    "profile" : ["https://fhir.ee/mpi/StructureDefinition/ee-mpi-patient-verified"]
  },
  "language" : "et",
  "identifier" : [{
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
    "family" : "Lööve",
    "given" : ["Leena"]
  }],
  "gender" : "female",
  "birthDate" : "1983-01-11",
  "address" : [{
    "use" : "work",
    "country" : "EE"
  }]
}

```
