Invariant: public-health-task-1
Description: "A cancelled or entered-in-error evidence request must state the reason"
Severity: #error
Expression: "(status = 'cancelled' or status = 'entered-in-error') implies statusReason.exists()"

Profile: PublicHealthEvidenceRequestTask
Parent: UZCoreEvidenceRequestTask
Id: public-health-evidence-request-task
Title: "Public Health Evidence Request Task"
Description: "Evidence collection request that a Ministry of Health employee creates in the PHR administration panel from selected confirmed cases or specimen test results, and later marks as completed or cancels"
* ^experimental = true
* ^status = #draft
* ^date = "2026-12-11"

* authoredOn 1..1
* authoredOn ^short = "Date the request was created; shown in the list of requests"

* status from PublicHealthEvidenceRequestTaskStatusVS (required)

* statusReason from PublicHealthEvidenceRequestTaskStatusReasonVS (required)
* statusReason ^short = "Reason the employee chose when cancelling the request: no longer needed or created in error"
* statusReason.concept 1..1 MS

* obeys public-health-task-1
