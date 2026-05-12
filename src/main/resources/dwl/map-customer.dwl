%dw 2.0
output application/json
---
{ id: payload.id, name: payload.firstName ++ " " ++ payload.lastName, email: lower(payload.email) }