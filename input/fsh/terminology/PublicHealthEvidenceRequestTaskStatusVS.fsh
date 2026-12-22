ValueSet: PublicHealthEvidenceRequestTaskStatusVS
Id: public-health-evidence-request-task-status-vs
Title: "Public health evidence request task statuses"
Description: "Task statuses that the PHR administration panel sets on an evidence collection request. The panel does not track execution, so the other task statuses are not used."
* insert IntegrationsValueSet(public-health-evidence-request-task-status-vs)
* ^status = #draft
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = "https://terminology.dhp.uz/fhir/core/CodeSystem/task-status-cs"

* $task-status#requested
* $task-status#completed
* $task-status#cancelled
* $task-status#entered-in-error
