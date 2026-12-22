CodeSystem: PublicHealthEvidenceRequestTaskStatusReasonSnomedCS
Id: public-health-evidence-request-task-status-reason-snomed-cs
Title: "Public health evidence request task status reason translations"
Description: "SNOMED CT supplement with Uzbek and Russian translations of the reasons for cancelling an evidence collection request."
* insert SupplementCodeSystemDraft(public-health-evidence-request-task-status-reason-snomed-cs, $sct, 2026.1.0)

* #410529002 "Not needed"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Больше не нужен"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Endi kerak emas"
* #723510000 "Entered in error"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Создан ошибочно"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Xato yaratilgan"
