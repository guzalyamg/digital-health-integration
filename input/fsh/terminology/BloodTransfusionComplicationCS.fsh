CodeSystem: BloodTransfusionComplicationCS
Id: blood-transfusion-complication-cs
Title: "Blood Transfusion Complication SNOMED CT Supplement"
Description: "SNOMED CT supplement containing Uzbek and Russian designations for adverse reactions occurring during or after a blood transfusion."

* insert SupplementCodeSystemDraft(
    blood-transfusion-complication-cs,
    $sct,
    2026.1.0
)

* #361098001 "Allergic transfusion reaction"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Аллергическая реакция"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Allergik reaksiya"

* #73301000 "Febrile transfusion reaction"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Фебрильная негемолитическая"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Febril nogemolitik"

* #36617002 "Immediate haemolytic transfusion reaction"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Острая гемолитическая"
  * ^designation[+].language = #uz
  * ^designation[=].value = "O'tkir gemolitik"

* #79337003 "Anaphylactic transfusion reaction"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Анафилактическая"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Anafilaktik"

* #35633007 "Transfusion reaction due to excess volume"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Перегрузка кровообращения (TACO)"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Qon aylanishi ortiqcha yuklamasi (TACO)"

* #82545002 "Blood transfusion reaction"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Другая трансфузионная реакция"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Boshqa transfuzion reaksiya"