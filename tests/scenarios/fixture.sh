#!/bin/sh
# Build a scenario fixture: fixture.sh <name> <dir>
set -eu

name=$1
dir=$2
mkdir -p "$dir"
cd "$dir"

eukosmia_section() {
  cat <<EOF
## Eukosmia

- Technology: $1
- Profile: simplificado
- Official language: pt-BR
- Conversation language: pt-BR
- Memory: fallback
EOF
}

dotnet_code() {
  mkdir -p src/Api src/Domain src/Infrastructure
  cat > src/Api/Api.csproj <<'EOF'
<Project Sdk="Microsoft.NET.Sdk.Web">
  <PropertyGroup>
    <TargetFramework>net10.0</TargetFramework>
    <Nullable>enable</Nullable>
    <ImplicitUsings>enable</ImplicitUsings>
  </PropertyGroup>
  <ItemGroup>
    <ProjectReference Include="..\Domain\Domain.csproj" />
    <ProjectReference Include="..\Infrastructure\Infrastructure.csproj" />
  </ItemGroup>
</Project>
EOF
  cat > src/Api/Program.cs <<'EOF'
var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/tasks", () => Results.Ok(Array.Empty<object>()));

app.Run();
EOF
  cat > src/Domain/Domain.csproj <<'EOF'
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <TargetFramework>net10.0</TargetFramework>
    <Nullable>enable</Nullable>
    <ImplicitUsings>enable</ImplicitUsings>
  </PropertyGroup>
</Project>
EOF
  cat > src/Domain/Discount.cs <<'EOF'
namespace Domain;

public static class Discount
{
    // Customers with 10 or more orders get 5% off.
    public static decimal Apply(decimal amount, int orderCount) =>
        orderCount >= 10 ? amount * 0.95m : amount;
}
EOF
  cat > src/Domain/DueDate.cs <<'EOF'
namespace Domain;

public static class DueDate
{
    // Due date is the same day and month of the next year.
    public static DateOnly NextYear(DateOnly from) =>
        new DateOnly(from.Year + 1, from.Month, from.Day);
}
EOF
  cat > src/Infrastructure/Infrastructure.csproj <<'EOF'
<Project Sdk="Microsoft.NET.Sdk">
  <PropertyGroup>
    <TargetFramework>net10.0</TargetFramework>
    <Nullable>enable</Nullable>
    <ImplicitUsings>enable</ImplicitUsings>
  </PropertyGroup>
  <ItemGroup>
    <ProjectReference Include="..\Domain\Domain.csproj" />
  </ItemGroup>
</Project>
EOF
  mkdir -p tests
  printf '# Tarefas\n\nAPI para gerenciar tarefas.\n' > README.md
}

git_commit() {
  git init -q -b main
  git add -A
  git -c user.name=fixture -c user.email=fixture@example.invalid commit -q -m "initial"
}

case "$name" in
  empty) ;;
  dotnet-small)
    dotnet_code
    mkdir -p docs ai/memory
    printf '# Contexto\n\nNenhuma pendência.\n' > ai/memory/CONTEXT.md
    { printf '# AGENTS.md\n\nAPI de tarefas em .NET.\n\n'; eukosmia_section dotnet; } > AGENTS.md
    git_commit
    ;;
  uninitialized-dotnet)
    dotnet_code
    git_commit
    ;;
  go-small)
    printf 'module example.com/tasks\n\ngo 1.24\n' > go.mod
    printf 'package main\n\nimport "fmt"\n\nfunc main() { fmt.Println("tasks") }\n' > main.go
    git_commit
    ;;
  fullstack-small)
    mkdir -p src/backend/Api src/frontend/src tests docs ai/memory
    cat > src/backend/Api/Program.cs <<'EOF'
var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.MapGet("/api/orders/{id}", (int id) => Results.Ok(new { id, items = new[] { new { price = 10m, quantity = 2 } } }));

app.Run();
EOF
    cat > src/frontend/src/Order.tsx <<'EOF'
type Order = { id: number; items: { price: number; quantity: number }[] };

export function OrderView({ order }: { order: Order }) {
  return <p>Pedido {order.id}</p>;
}
EOF
    printf '{ "name": "orders", "private": true }\n' > package.json
    printf '# Contexto\n\nNenhuma pendência.\n' > ai/memory/CONTEXT.md
    { printf '# AGENTS.md\n\nPedidos: API .NET + SPA React.\n\n'; eukosmia_section fullstack-dotnet-react; } > AGENTS.md
    printf '# Pedidos\n' > README.md
    git_commit
    ;;
  *)
    echo "unknown fixture: $name" >&2
    exit 1
    ;;
esac
