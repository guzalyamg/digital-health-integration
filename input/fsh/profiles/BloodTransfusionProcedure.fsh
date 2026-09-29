Profile: BloodTransfusionProcedure
Parent: UZCoreProcedure
Id: blood-transfusion-procedure
Title: "Blood Transfusion Procedure"
Description: "Transfusion protocol. Records the administration of a blood component to a recipient: which unit was transfused, to whom, when, by whom, on what clinical indication and with what outcome, together with the compatibility checks and monitoring required by the Ministry of Health transfusion form."
* ^experimental = true
* ^status = #active
* ^date = "2026-09-28"
* ^publisher = "Uzinfocom"

// ==================== Identification ====================
* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains transfusionId 1..1 MS
* identifier[transfusionId].system = "https://dhp.uz/fhir/core/sid/uz/blood"
* identifier[transfusionId].value 1..1
* identifier[transfusionId] ^short = "Transfusion protocol number"

// ==================== What was done ====================
// have to do: need to narrow this to transfusion codes we use
* code 1..1 MS
* code ^short = "Type of transfusion: red cells, plasma, platelets or cryoprecipitate"

* status MS
* status ^comment = "The system does not store a transfusion state: the protocol is created for a procedure that has already taken place, so in practice completed is used. The remaining codes come from the standard: stopped records a transfusion interrupted by a reaction, with the cause carried in statusReason."

* statusReason MS
* statusReason ^short = "Why the transfusion was not performed or was interrupted: reaction, product failure, patient refusal"

// ==================== Who and when ====================
* subject only Reference(UZCorePatient)
* subject ^short = "The recipient — not to be confused with the donor in BloodCollectionProcedure"

* encounter only Reference(UZCoreEncounter)
* basedOn only Reference(UZCoreServiceRequest)
* basedOn ^short = "The clinical order for the transfusion; the same order is referenced from the component request"

* occurrence[x] only Period
* occurrence[x] ^short = "Start and end time of the transfusion"

* performer.function from BloodPerformerRoleVS (extensible)
* performer.actor only Reference(UZCorePractitioner or UZCorePractitionerRole)
* location only Reference(UZCoreLocation)
* location ^short = "Ward, operating theatre or intensive care unit"

// ==================== Clinical context ====================
* reason MS
* reason from ICD10VS (extensible)
* reason ^short = "Clinical indication for the transfusion"
* reason ^comment = "Coded with ICD-10 rather than SNOMED CT, which the base specification suggests: the system records the indication in the «Диагноз МКБ-10» field of the recipient form. A laboratory result may also serve as an indication, for example a low haemoglobin, which is why Observation remains a permitted reference target."

* outcome MS
* complication from BloodTransfusionComplicationVS (extensible)
* complication ^short = "Adverse reactions during or after the transfusion"
* complication ^comment = "Not to be confused with statusReason, which records why a procedure was interrupted; this element records what happened to the patient."

// ==================== Traceability ====================
* used 1..* MS
// have to do: change to our product profiles when they are done
* used only CodeableReference(BiologicallyDerivedProduct)
* used ^short = "The unit of blood component that was transfused"
* used ^comment = "The key traceability element: the donor is reached through it. For whole blood and apheresis products the chain is short — used leads to the donation product whose collection.source names the donor. For components obtained by processing it is one step longer, through parent to the original donation. There is deliberately no separate donor element on the protocol, so that the reference is not stored in two places where the two could diverge."

* supportingInfo only Reference(UZCoreObservation)
* supportingInfo ^short = "Observations evidencing the safety of the transfusion"
* supportingInfo ^comment = "Confirmed by the Ministry of Health form «Гемотрансфузия баённомаси»: ABO compatibility, Rh-Hr compatibility, the biological test before the start, monitoring of blood pressure, pulse and temperature at six points — before, during, immediately after, after one hour, after three hours and after twenty-four hours — and observation of urine colour and volume as an indicator of a haemolytic reaction. Blood groups of the recipient and donor are not duplicated here; they are reached through subject and used."

* report MS
* note MS


Instance: transfusion-000789
InstanceOf: BloodTransfusionProcedure
Usage: #example
Title: "Blood Transfusion Procedure Example"
Description: "Example transfusion of packed red blood cells for anaemia, completed without complications"

* identifier[transfusionId].system = $blood-id
* identifier[transfusionId].value = "BT-2025-000789"

* status = #completed
* code = $sct#71493000 "Transfusion of packed red blood cells"

* subject = Reference(Patient/example-salim)

* occurrencePeriod.start = "2025-09-01T10:00:00+05:00"
* occurrencePeriod.end = "2025-09-01T12:30:00+05:00"

* performer[0].function = blood-performer-role-cs#transfusiologist-doctor
* performer[=].actor = Reference(Practitioner/example-practitioner)

* reason[0].concept = $icd-10#D64 "Other anaemias"

* used[0].reference = Reference(BiologicallyDerivedProduct/rbc-0088231)

* outcome = $sct#385669000 "Successful"

* note[0].text = "No adverse reaction observed during or after transfusion."



// have to do: temporary, change to BloodComponentProduct later when itll be added
Instance: rbc-0088231
InstanceOf: BiologicallyDerivedProduct
Usage: #example
Title: "Blood Component Unit Example"
Description: "Example unit of packed red blood cells referenced from the transfusion protocol."

* identifier[0].system = $blood-id
* identifier[=].value = "BB-DON-2025-00123"
* productCode = $sct#431069006 "Packed red blood cells"
* expirationDate = "2025-09-20T23:59:00+05:00"