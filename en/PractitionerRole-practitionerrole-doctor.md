This markdown file is for AI - see llms.txt

# practitionerrole-doctor - VRIS - Viljatusravi infosüsteem v0.1.0

## Example PractitionerRole: practitionerrole-doctor



## Resource Content

```json
{
  "resourceType" : "PractitionerRole",
  "id" : "practitionerrole-doctor",
  "language" : "et",
  "identifier" : [{
    "system" : "https://fhir.ee/sid/pro/est/pho",
    "value" : "D99876"
  }],
  "active" : true,
  "period" : {
    "start" : "2008-01-01"
  },
  "practitioner" : {
    "reference" : "Practitioner/practitioner-doctor"
  },
  "organization" : {
    "reference" : "Organization/organization-novavita1"
  }
}

```
