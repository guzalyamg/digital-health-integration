> Перевод подготовлен автоматически; при расхождениях используйте английский оригинал.

Public Health Evidence Request Task фиксирует запрос на сбор доказательств, который сотрудник Минздрава создаёт в административной панели PHR. Сотрудник выбирает подтверждённые случаи ([Condition](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-condition.html)) или результаты исследований проб ([Observation](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-observation.html)), указывает тему и описание, а затем отмечает выполнение запроса или отменяет его. У запроса нет исполнителей, сроков и контроля исполнения, уведомления не отправляются, запрос не удаляется: он остаётся в списке со своим статусом. Профиль основан на [UZ Core Task Evidence Request](https://dhp.uz/fhir/core/ru/StructureDefinition-uz-core-evidence-request-task.html).

### Обязательные элементы и Must Support

Must Support означает, что система должна заполнять элемент, когда данные есть, и обрабатывать его при получении; это не делает каждый элемент обязательным. См. [Must Support](https://dhp.uz/fhir/core/ru/must-support.html).

#### Каждый Task обязан содержать

Каждый запрос содержит статус, намерение `order`, код запроса на сбор доказательств, тему и описание, дату создания запроса и хотя бы одно основание: подтверждённый случай или результат исследования пробы. Отменённый запрос и запрос, созданный ошибочно, должны содержать причину.

#### Каждый Task должен поддерживать

- статус (requested / completed / cancelled / entered-in-error)
- сотрудника Минздрава, который создал запрос
- дату выполнения или отмены запроса
- причину отмены запроса (больше не нужен / создан ошибочно)
- комментарий при отметке о выполнении

### Сборка JSON по шагам

Новый запрос, созданный по подтверждённому случаю, имеет статус `requested`:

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

Если запрос оказался дубликатом или создан с неверным основанием, сотрудник отменяет его как созданный ошибочно; причина обязательна. Запрос, который больше не нужен, получает статус `cancelled` с причиной. Сотрудник выбирает одну из двух причин, они передаются кодами SNOMED CT в `statusReason.concept`: `410529002` (больше не нужен) со статусом `cancelled`, `723510000` (создан ошибочно) со статусом `entered-in-error`:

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

Полные примеры: [выполненный запрос](Task-example-public-health-evidence-request.html), [запрос, созданный ошибочно](Task-example-public-health-evidence-request-cancelled.html), [новый запрос по результату исследования питьевой воды из ЛИС СЭС](Task-example-public-health-evidence-request-specimen-result.html).

Чтение и обновление запросов — в разделе [Quick Start](#quick-start).
