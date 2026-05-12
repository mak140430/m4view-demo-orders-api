%dw 2.0
output application/json
---
{
  externalId: payload.orderNumber,
  customerId: payload.customer.id,
  lines: payload.items map {
    sku: $.sku,
    quantity: $.qty,
    price: $.price
  },
  total: sum(payload.items map ($.qty * $.price))
}