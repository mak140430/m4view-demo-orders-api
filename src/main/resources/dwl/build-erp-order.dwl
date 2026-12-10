%dw 2.0
output application/json
---
{
  externalId: payload.orderNumber,
  customerId: payload.customer.id,
  lines: payload.items map {
    sku: $.sku,
    quantity: $.qty,
    price: $.price,
    discounted: payload.customer.tier == "VIP"
  },
  currency: payload.currency default "EUR",
  total: sum(payload.items map ($.qty * $.price))
}