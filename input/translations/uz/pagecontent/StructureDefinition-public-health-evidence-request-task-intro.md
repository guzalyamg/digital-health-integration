> Tarjima avtomatik tayyorlangan; tafovut bo'lsa inglizcha asl nusxadan foydalaning.

Public Health Evidence Request Task Sog'liqni saqlash vazirligi xodimi PHR boshqaruv panelida yaratadigan dalil yig'ish so'rovini qayd etadi. Xodim tasdiqlangan holatlarni ([Condition](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-condition.html)) yoki namuna tadqiqoti natijalarini ([Observation](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-observation.html)) tanlaydi, mavzu va tavsifni yozadi, keyin so'rovni bajarildi deb belgilaydi yoki bekor qiladi. So'rovda ijrochi, muddat va ijro nazorati yo'q, bildirishnoma yuborilmaydi, so'rov o'chirilmaydi: u ro'yxatda o'z holati bilan qoladi. Profil [UZ Core Task Evidence Request](https://dhp.uz/fhir/core/uz/StructureDefinition-uz-core-evidence-request-task.html) asosida tuzilgan.

### Majburiy va Must Support elementlar

Must Support — ma'lumot mavjud bo'lsa, tizim elementni to'ldirishi va qabul qilganda uni qayta ishlashi kerak degani; bu har bir elementni majburiy qilmaydi. Qarang: [Must Support](https://dhp.uz/fhir/core/uz/must-support.html).

#### Har bir Task'da bo'lishi shart

Har bir so'rovda holat, `order` niyati, dalil yig'ish so'rovi kodi, mavzu va tavsif, so'rov yaratilgan sana va kamida bitta asos bo'ladi: tasdiqlangan holat yoki namuna tadqiqoti natijasi. Bekor qilingan va xato yaratilgan so'rovda sabab ko'rsatilishi shart.

#### Har bir Task qo'llab-quvvatlashi kerak

- holat (requested / completed / cancelled / entered-in-error)
- so'rovni yaratgan Sog'liqni saqlash vazirligi xodimi
- so'rov bajarilgan yoki bekor qilingan sana
- so'rovni bekor qilish sababi (endi kerak emas / xato yaratilgan)
- bajarildi deb belgilashda yoziladigan izoh

### JSON'ni bosqichma-bosqich tuzish

Tasdiqlangan holat bo'yicha yaratilgan yangi so'rov `requested` holatida bo'ladi:

```json
{
  "resourceType": "Task",
  "meta": {
    "profile": [
      "https://dhp.uz/fhir/integrations/StructureDefinition/public-health-evidence-request-task"
    ]
  },
  "language": "uz",
  "status": "requested",
  "intent": "order",
  "code": {
    "coding": [
      {
        "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-codes-cs",
        "code": "evidence-request",
        "display": "Dalil yig'ish so'rovi"
      }
    ]
  },
  "description": "Oshxonada ichak infeksiyasi: ovqat va suv namunalarini olish",
  "authoredOn": "2026-11-18",
  "requester": {
    "reference": "PractitionerRole/example-public-health-ministry-employee-role"
  },
  "input": [
    {
      "type": {
        "coding": [
          {
            "system": "https://terminology.dhp.uz/fhir/core/CodeSystem/task-input-type-cs",
            "code": "evidence-basis",
            "display": "Dalil yig'ish so'rovining asosi"
          }
        ]
      },
      "valueReference": {
        "reference": "Condition/example-public-health-case"
      }
    }
  ]
}
```

So'rov takroriy yoki noto'g'ri asos bilan yaratilgan bo'lsa, xodim uni xato yaratilgan deb bekor qiladi; sabab majburiy. Endi kerak bo'lmagan so'rov sabab bilan `cancelled` holatini oladi. Xodim ikkita sababdan birini tanlaydi, ular `statusReason.concept` ichida SNOMED CT kodlari bilan yuboriladi: `410529002` (endi kerak emas) `cancelled` holati bilan, `723510000` (xato yaratilgan) `entered-in-error` holati bilan:

```json
{
  "status": "entered-in-error",
  "lastModified": "2026-11-19",
  "statusReason": {
    "concept": {
      "coding": [
        {
          "system": "http://snomed.info/sct",
          "code": "723510000"
        }
      ]
    }
  }
}
```

To'liq misollar: [bajarilgan so'rov](Task-example-public-health-evidence-request.html), [xato yaratilgan so'rov](Task-example-public-health-evidence-request-cancelled.html), [SEX LIS dagi ichimlik suvi natijasi bo'yicha yangi so'rov](Task-example-public-health-evidence-request-specimen-result.html).

So'rovlarni o'qish va yangilash — [Quick Start](#quick-start) bo'limida.
