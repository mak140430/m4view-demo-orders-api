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
  taxRate: 0.08,
  total: round(sum(payload.items map ($.qty * $.price)) * 100) / 100
}