Public Health Evidence Request Task records a request to collect evidence that a Ministry of Health employee creates in the PHR administration panel. The employee selects confirmed cases ([Condition](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-condition.html)) or specimen test results ([Observation](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-observation.html)), states the subject and description, and later marks the request as completed or cancels it. The request has no assignees, deadlines or execution control, sends no notifications, and is never deleted: it stays in the list with its status. The profile is based on [UZ Core Task Evidence Request](https://dhp.uz/fhir/core/en/StructureDefinition-uz-core-evidence-request-task.html).

### Mandatory and Must Support data elements

Must Support means the system must populate the element when the data is available and process it when received; it does not make every element mandatory. See [Must Support](https://dhp.uz/fhir/core/en/must-support.html).

#### Each Task Must Have

Each request requires a status, the intent `order`, the evidence collection request code, the subject and description, the date the request was created, and at least one basis: a confirmed case or a specimen test result. A cancelled request or a request created in error must state the reason.

#### Each Task Must Support

- status (requested / completed / cancelled / entered-in-error)
- Ministry of Health employee who created the request
- date the request was completed or cancelled
- reason the request was cancelled (no longer needed / created in error)
- comment added when the request is marked as completed

### Building the JSON, step by step

A new request, created from a confirmed case, has the status `requested`:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/public-health-evidence-request-task"
    ]
  },
  "language": "uz",
  "status": "requested",
  "intent": "order",
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
        "code": "evidence-request",
        "display": "Dalil yig'ish so'rovi"
      }
    ]
  },
  "description": "Oshxonada ichak infeksiyasi: ovqat va suv namunalarini olish",
  "authoredOn": "2026-11-18",
  "requester": {
    "reference": "PractitionerRole/example-public-health-ministry-employee-role"
  },
  "input": [
    {
      "type": {
        "coding": [
          {
            "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
            "code": "evidence-basis",
            "display": "Dalil yig'ish so'rovining asosi"
          }
        ]
      },
      "valueReference": {
        "reference": "Condition/example-public-health-case"
      }
    }
  ]
}
```

When the request turns out to be a duplicate or to have a wrong basis, the employee cancels it as created in error; the reason is required. A request that is no longer needed gets the status `cancelled` with its reason. The employee chooses one of two reasons, sent as SNOMED CT codes in `statusReason.concept`: `410529002` (no longer needed) with `cancelled`, `723510000` (created in error) with `entered-in-error`:

```json
{
  "status": "entered-in-error",
  "lastModified": "2026-11-19",
  "statusReason": {
    "concept": {
      "coding": [
        {
          "system": "http://snomed.info/sct",
          "code": "723510000"
        }
      ]
    }
  }
}
```

Full examples: [completed request](Task-example-public-health-evidence-request.html), [request created in error](Task-example-public-health-evidence-request-cancelled.html), [new request based on a LIS SES drinking water result](Task-example-public-health-evidence-request-specimen-result.html).

See the [Quick Start](#quick-start) for reading and updating requests.
