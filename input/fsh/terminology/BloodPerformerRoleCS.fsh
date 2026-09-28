CodeSystem: BloodPerformerRoleCS
Id: blood-performer-role-cs
Title: "Blood Service Performer Role"
Description: "Roles performed by healthcare professionals during blood donation and transfusion procedures in Uzbekistan."
* insert OriginalCodeSystemDraft(blood-performer-role-cs)

* #transfusiologist-doctor "Transfuziolog-shifokor"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Врач-трансфузиолог"
  * ^designation[+].language = #en
  * ^designation[=].value = "Transfusiologist doctor"

* #phlebotomist-nurse "Flebotomist-hamshira"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Медсестра-флеботомист"
  * ^designation[+].language = #en
  * ^designation[=].value = "Phlebotomist nurse"

* #lab-technician "Laborant"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Лаборант"
  * ^designation[+].language = #en
  * ^designation[=].value = "Lab technician"

* #general-physician "Terapevt-shifokor"
  * ^designation[0].language = #ru
  * ^designation[=].value = "Врач-терапевт"
  * ^designation[+].language = #en
  * ^designation[=].value = "General physician"