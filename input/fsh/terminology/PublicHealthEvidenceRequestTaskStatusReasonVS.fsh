ValueSet: PublicHealthEvidenceRequestTaskStatusReasonVS
Id: public-health-evidence-request-task-status-reason-vs
Title: "Public health evidence request task status reasons"
Description: "Reasons that a Ministry of Health employee chooses from when cancelling an evidence collection request in the PHR administration panel."
* insert IntegrationsValueSet(public-health-evidence-request-task-status-reason-vs)
* ^status = #draft
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(PublicHealthEvidenceRequestTaskStatusReasonSnomedCS)

* $sct#410529002 "Not needed"
* $sct#723510000 "Entered in error"
