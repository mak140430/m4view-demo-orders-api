%dw 2.0
output application/json
---
{ orderNumber: vars.orderNumber, erpId: payload.id, status: "CREATED" }