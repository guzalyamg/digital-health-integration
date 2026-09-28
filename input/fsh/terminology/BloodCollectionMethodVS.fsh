ValueSet: BloodCollectionMethodVS
Id: blood-collection-method-vs
Title: "Blood Collection Method ValueSet"
Description: "Methods of blood collection used by the blood service of Uzbekistan. Corresponds to the dict_donation_types dictionary of the blood service information system: WHOLE_BLOOD, PLASMAPHERESIS and PLATELETPHERESIS. Donor category governs which methods are permitted — staff donors may undergo apheresis, reserve donors may donate whole blood only."

* insert IntegrationsValueSet(blood-collection-method-vs)
* ^experimental = true
* ^extension[0].url = $valueset-supplement
* ^extension[=].valueCanonical = Canonical(BloodCollectionMethodCS)

* $sct#25179006 "Blood unit collection"
* $sct#20720000 "Plasmapheresis"
* $sct#72541002 "Plateletpheresis"