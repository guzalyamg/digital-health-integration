CodeSystem: DonationCompensationTypeCS
Id: donation-compensation-type-cs
Title: "Donation Compensation Type"
Description: "Whether a blood donation is voluntary or compensated. Confirmed against the donor registration form of the blood service information system, field «Тип посещения»."
* insert OriginalCodeSystemDraft(donation-compensation-type-cs)

* #FREE "Beg'araz"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Безвозмездный"
  * ^designation[+].language = #en
  * ^designation[=].value = "Voluntary"

* #PAID "Pullik"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Возмездный"
  * ^designation[+].language = #en
  * ^designation[=].value = "Compensated"