ValueSet: BloodTransfusionComplicationVS
Id: blood-transfusion-complication-vs
Title: "Blood Transfusion Complication ValueSet"
Description: "Adverse reactions occurring during or after a blood transfusion. The generic code 82545002 covers reactions that do not fall into any of the listed categories. Absence of complications is expressed by leaving the element empty: the fact that the patient was monitored is evidenced by the observations referenced from supportingInfo."

* insert IntegrationsValueSet(blood-transfusion-complication-vs)
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(BloodTransfusionComplicationCS)

* $sct#361098001 "Allergic transfusion reaction"
* $sct#73301000 "Febrile transfusion reaction"
* $sct#36617002 "Immediate haemolytic transfusion reaction"
* $sct#79337003 "Anaphylactic transfusion reaction"
* $sct#35633007 "Transfusion reaction due to excess volume"
* $sct#82545002 "Blood transfusion reaction"