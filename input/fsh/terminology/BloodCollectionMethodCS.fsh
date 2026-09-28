CodeSystem: BloodCollectionMethodCS
Id: blood-collection-method-cs
Title: "Blood Collection Method SNOMED CT Supplement"
Description: "SNOMED CT supplement containing Uzbek and Russian designations for the blood collection methods used by the blood service of Uzbekistan."

* insert SupplementCodeSystemDraft(
    blood-collection-method-cs,
    $sct,
    2026.1.0
)

* #25179006 "Blood unit collection"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Цельная кровь"
  * ^designation[+].language = #uz
  * ^designation[=].value = "To'liq qon"

* #20720000 "Plasmapheresis"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Плазмаферез"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Plazmaferez"

* #72541002 "Plateletpheresis"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Тромбоцитоферез"
  * ^designation[+].language = #uz
  * ^designation[=].value = "Trombositaferez"