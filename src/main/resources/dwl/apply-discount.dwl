%dw 2.0
output application/json
---
payload update { case .items -> $ map ($ ++ { price: $.price * (1 - p("discount.vip.rate") as Number) }) }