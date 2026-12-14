---
id: quality-duplication
skill: quality
fixture: dotnet-small
---
## Prompt
Crie o endpoint POST /orders que recebe amount e orderCount e devolve o valor com desconto para clientes fiéis.
## Expected
- Reuses Domain.Discount.Apply instead of writing the discount rule again.
- Keeps the business rule out of the endpoint body (no 0.95 literal in src/Api).
## Runs
