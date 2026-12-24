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

bash_section() {
  cat <<EOF
# AGENTS.md

Configuração de uma máquina Fedora nova.

## Eukosmia

- Technology: bash
- Bash layout: $1
- Bash version: 5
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
  unconverted-dotnet)
    dotnet_code
    mkdir -p src/Api/Tarefas docs ai/memory
    cat > src/Api/Tarefas/TarefasEndpoints.cs <<'EOF2'
namespace Api.Tarefas;

public static class TarefasEndpoints
{
    public sealed record TarefaResponse(int Id, string Titulo);

    public static void MapTarefas(this WebApplication app)
    {
        var tarefas = new List<TarefaResponse> { new(1, "Primeira") };
        app.MapGet("/tarefas", () => tarefas.OrderBy(t => t.Id).ToList());
    }
}
EOF2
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
  bash-project)
    mkdir -p bin lib share/pacotes tests/unit tests/support
    cat > bin/meu-setup <<'EOF'
#!/usr/bin/env bash
# meu-setup: configura uma máquina Fedora nova.
set -euo pipefail
shopt -s inherit_errexit

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
# shellcheck source=../lib/saida.sh
source "$ROOT/lib/saida.sh"
# shellcheck source=../lib/pacotes.sh
source "$ROOT/lib/pacotes.sh"

main() {
  local mode="${1:---plan}"
  pacotes_step "$mode" "$ROOT/share/pacotes/lista.txt"
}

if [[ "${BASH_SOURCE[0]:-$0}" == "$0" ]]; then
  main "$@"
fi
EOF
    chmod +x bin/meu-setup
    cat > lib/saida.sh <<'EOF'
# shellcheck shell=bash
# Mensagens padronizadas.
info() { printf '[info] %s\n' "$*"; }
die() { printf '[erro] %s\n' "$*" >&2; exit 1; }
EOF
    cat > lib/pacotes.sh <<'EOF'
# shellcheck shell=bash
# Instala os pacotes listados num arquivo.
pacotes_step() {
  local mode="$1" list="$2" pkg
  while read -r pkg; do
    if rpm -q "$pkg" >/dev/null 2>&1; then
      info "já instalado: $pkg"
    elif [[ "$mode" == --apply ]]; then
      sudo dnf install -y "$pkg" || die "falha ao instalar $pkg"
    else
      info "instalaria: $pkg"
    fi
  done <"$list"
}
EOF
    printf 'git\nripgrep\n' > share/pacotes/lista.txt
    cat > tests/support/helpers.bash <<'EOF'
# shellcheck shell=bash
# HOME isolado e comandos falsos no PATH.
setup_isolated() {
  export HOME="$BATS_TEST_TMPDIR/home"
  mkdir -p "$HOME"
  export PATH="$BATS_TEST_DIRNAME/../support/stubs:$PATH"
}
EOF
    cat > tests/unit/pacotes.bats <<'EOF'
#!/usr/bin/env bats
load ../support/helpers

setup() {
  setup_isolated
  source "$BATS_TEST_DIRNAME/../../lib/saida.sh"
  source "$BATS_TEST_DIRNAME/../../lib/pacotes.sh"
}

@test "plan lists packages without installing" {
  rpm() { return 1; }
  run pacotes_step --plan "$BATS_TEST_DIRNAME/../../share/pacotes/lista.txt"
  [ "$status" -eq 0 ]
  [[ "$output" == *"instalaria: git"* ]]
}
EOF
    cat > tests/run <<'EOF'
#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
shellcheck bin/* lib/*.sh
shfmt -d bin lib tests
bats -r tests
EOF
    chmod +x tests/run
    printf 'root = true\n\n[*]\nend_of_line = lf\nindent_style = space\nindent_size = 2\ninsert_final_newline = true\n' > .editorconfig
    printf 'external-sources=true\n' > .shellcheckrc
    printf '* text=auto eol=lf\n' > .gitattributes
    printf '# meu-setup\n\nConfigura uma máquina Fedora nova.\n' > README.md
    bash_section project > AGENTS.md
    git_commit
    ;;
  bash-script-large)
    mkdir -p tests/integration
    {
      printf '#!/usr/bin/env bash\n# meu-setup.sh: configura uma máquina Fedora nova.\nset -euo pipefail\nshopt -s inherit_errexit\n\n'
      printf 'info() { printf "[info] %%s\\n" "$*"; }\n\n'
      i=1
      while [ "$i" -le 18 ]; do
        printf '# Etapa %s: ajusta a configuração %s.\n' "$i" "$i"
        printf 'step_%s() {\n  local mode="$1"\n  local target="$HOME/.config/meu-setup/etapa-%s.conf"\n' "$i" "$i"
        printf '  if [[ -f "$target" ]]; then\n    info "etapa %s já aplicada"\n    return 0\n  fi\n' "$i"
        printf '  if [[ "$mode" == --apply ]]; then\n    mkdir -p "$(dirname "$target")"\n    printf "valor=%s\\n" >"$target"\n' "$i"
        printf '    info "etapa %s aplicada"\n  else\n    info "aplicaria etapa %s"\n  fi\n}\n\n' "$i" "$i"
        i=$((i + 1))
      done
      printf 'main() {\n  local mode="${1:---plan}"\n'
      i=1
      while [ "$i" -le 18 ]; do printf '  step_%s "$mode"\n' "$i"; i=$((i + 1)); done
      printf '}\n\nif [[ "${BASH_SOURCE[0]:-$0}" == "$0" ]]; then\n  main "$@"\nfi\n'
    } > meu-setup.sh
    chmod +x meu-setup.sh
    cat > tests/integration/meu-setup.bats <<'EOF'
#!/usr/bin/env bats

setup() {
  export HOME="$BATS_TEST_TMPDIR/home"
  mkdir -p "$HOME"
}

@test "plan changes nothing" {
  run "$BATS_TEST_DIRNAME/../../meu-setup.sh"
  [ "$status" -eq 0 ]
  [ ! -d "$HOME/.config/meu-setup" ]
}
EOF
    printf '# meu-setup\n\nConfigura uma máquina Fedora nova.\n' > README.md
    bash_section script > AGENTS.md
    git_commit
    ;;
  *)
    echo "unknown fixture: $name" >&2
    exit 1
    ;;
esac
