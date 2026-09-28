Profile: BloodDonorPatient
Parent: UZCorePatient
Id: blood-donor-patient
Title: "Blood Donor Patient"
Description: "Blood donor. Constrains UZCorePatient with the identification and demographic requirements of blood donation: the national identifier (PINFL) is mandatory because a donor cannot be registered without it, date of birth is required to verify age eligibility, and sex determines the permitted donation volume and frequency."
* ^experimental = true
* ^status = #active
* ^date = "2026-09-28"
* ^publisher = "Uzinfocom"

// PINFL is the only field marked mandatory on the donor registration form;
// the remaining demographics are populated from it automatically
* identifier 1..* MS
* identifier[nationalId] 1..1 MS
* identifier[nationalId] ^short = "PINFL of the donor"

// internal donor number of the blood service system, e.g. VT-00055
* identifier contains donorId 0..1 MS
* identifier[donorId].system = "https://dhp.uz/fhir/core/sid/pid/uz/blood"
* identifier[donorId] ^short = "Internal donor number assigned by the blood service system"

* name 1..* MS
* telecom MS

* birthDate 1..1 MS
* birthDate ^short = "Used to verify the donor's age eligibility"

* gender 1..1 MS
* gender ^short = "Determines the permitted donation volume and frequency"


Instance: salim-usmanov
InstanceOf: BloodDonorPatient
Usage: #example
Title: "Blood Donor Patient Example"
Description: "Example blood donor Salim Usmanov, registered at the Andijan blood transfusion station"

* identifier[nationalId].value = "30211975910033"
* identifier[nationalId].use = #official
* identifier[donorId].system = $blood-donor-id
* identifier[donorId].value = "VT-00055"
* identifier[donorId].use = #usual

* name[0].text = "Usmanov Salim Salievich"
* name[=].family = "Usmanov"
* name[=].given[0] = "Salim"
* name[=].given[+] = "Salievich"

* gender = #male
* birthDate = "1990-05-12"

* telecom[0].system = #phone
* telecom[=].value = "998-90-111-22-33"
* telecom[=].use = #mobile

* address[0].use = #home
* address[0].type = #physical
* address[0].district = "Qo'qon tumani"
* address[0].state = "Farg'ona viloyati"
* address[0].text = "Chorsu MFY, Amir Temur ko'chasi 12"