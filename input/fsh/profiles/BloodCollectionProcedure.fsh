Profile: BloodCollectionProcedure
Parent: UZCoreProcedure
Id: blood-collection-procedure
Title: "Blood Collection Procedure"
Description: "Blood donation session. Records the collection of whole blood or of a component obtained by apheresis: who donated, by which method, when, by whom and with what outcome. The identifier of this procedure is the donation event identifier referenced from the resulting blood product, which makes the whole chain from collection to transfusion traceable."
* ^experimental = true
* ^status = #active
* ^date = "2026-09-28"
* ^publisher = "Uzinfocom"

// ==================== Identification ====================
* identifier 1..* MS
* identifier ^slicing.discriminator.type = #value
* identifier ^slicing.discriminator.path = "system"
* identifier ^slicing.rules = #open
* identifier contains donationId 1..1 MS
* identifier[donationId].system = "https://dhp.uz/fhir/core/sid/uz/blood"
* identifier[donationId].value 1..1
* identifier[donationId] ^short = "Donation event identifier, referenced from BiologicallyDerivedProduct.biologicalSourceEvent"

// ======================== What was done ====================
* code 1..1 MS
* code from BloodCollectionMethodVS (required)
* code ^short = "Collection method: whole blood, plasmapheresis or plateletpheresis"
* code ^comment = "Which methods a donor may undergo depends on the donor category recorded in BloodDonorCategoryObservation: staff donors may undergo apheresis, reserve donors may donate whole blood only. Confirmed by the dict_donor_category_allowed_types table of the blood service information system."

* category from DonationCompensationTypeVS (extensible)
* category ^short = "Compensation type of the donation: voluntary or compensated"

// have to do: bind to deferral reasons VS when we make it, same list is used here
* statusReason MS
* statusReason ^short = "Why the collection was not completed or was interrupted — reuses the donor deferral reasons"

// ========================== Who and when =======================
* subject only Reference(BloodDonorPatient)
* subject ^short = "The donor — not to be confused with the recipient in BloodTransfusionProcedure"

* encounter only Reference(UZCoreEncounter)
* encounter ^short = "Donation visit during which the collection took place"

* basedOn only Reference(UZCoreServiceRequest)
* basedOn ^short = "Appointment or request, when the visit was arranged in advance"

* occurrence[x] only Period
* occurrence[x] ^short = "Start and end time of the collection session"

* performer.function from BloodPerformerRoleVS (extensible)
* performer.function ^short = "Role in this particular procedure, not the person's profession in general"
* performer.function ^comment = "The national occupation classifier position-and-profession-vs is deliberately not used here: it holds over twelve thousand codes and describes what a person is by profession, whereas this element records what they did during this collection. The profession itself is carried by the PractitionerRole referenced from actor."
* performer.actor only Reference(UZCorePractitioner or UZCorePractitionerRole)

* location only Reference(UZCoreLocation)
* location ^short = "Collection room, or the site of a mobile collection drive"

// ==================== Outcome ====================
* outcome MS
* outcome ^short = "Result of the collection attempt"
* outcome ^comment = "Binding inherited from UZCoreProcedure with extensible strength. Confirmed by the «Результат» column of the donation history screen. The code 385670004 Partially successful covers a collection that was started but did not reach the required volume."

* complication from BloodDonationComplicationVS (extensible)
* complication ^short = "Adverse reactions of the donor during or after the collection"

// ==================== Supporting data ====================
* used MS
* used ^short = "Equipment used during the collection — apheresis machine, collection set, bag"
* used ^comment = "Unlike BloodTransfusionProcedure.used, which references the transfused product itself. The blood service system does not store equipment data, so the element is left open without a bound code list."

* supportingInfo only Reference(UZCoreObservation)
* supportingInfo ^short = "Pre-donation screening results: haemoglobin, blood pressure, pulse, temperature"
* supportingInfo ^comment = "Confirmed by the «Скрининг» tab of the donor card, which holds height, weight, BMI, blood pressure, pulse and temperature."

* report MS
* note MS


Instance: donation-0088231
InstanceOf: BloodCollectionProcedure
Usage: #example
Title: "Blood Collection Procedure Example"
Description: "Example whole blood donation by Salim Usmanov, completed successfully without complications"

* identifier[donationId].system = $blood-id
* identifier[donationId].value = "DON-2025-0088231"

* status = #completed
* code = $sct#25179006 "Blood unit collection"
* category = donation-compensation-type-cs#FREE

* subject = Reference(Patient/salim-usmanov)

* occurrencePeriod.start = "2025-08-20T09:00:00+05:00"
* occurrencePeriod.end = "2025-08-20T09:45:00+05:00"

* performer[0].function = blood-performer-role-cs#phlebotomist-nurse
* performer[=].actor = Reference(Practitioner/example-practitioner)

* outcome = $sct#385669000 "Successful"

* note[0].text = "Donation completed without complication; donor rested 15 minutes post-collection."