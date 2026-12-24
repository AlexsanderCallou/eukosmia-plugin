# Eukosmia

Especialista em engenharia de software para agentes de IA. É um plugin de
skills, no estilo do [superpowers](https://github.com/obra/superpowers), que
mantém organizado o desenvolvimento assistido por IA:

- estrutura de projeto aprovada;
- decisões governadas, com aprovação nos pontos certos;
- código de produção legível;
- testes que pegam falhas de verdade;
- documentação atual (C4 e ADRs);
- continuidade entre sessões.

O Eukosmia roda junto com outros plugins. Ele resolve só o que já sabe
resolver e deixa o resto para os outros.

## Instalação

Os comandos abaixo baixam o plugin direto do GitHub. Não é preciso clonar
o repositório. O plugin ainda não está nas lojas oficiais de plugins.

### Claude Code

```text
/plugin marketplace add AlexsanderCallou/eukosmia-plugin
/plugin install eukosmia@eukosmia
```

Um hook de início de sessão carrega a skill `using-eukosmia` em toda sessão.

### Codex

```bash
codex plugin marketplace add AlexsanderCallou/eukosmia-plugin
codex plugin add eukosmia@eukosmia
```

Limitação: no Codex o plugin não tem hook de início de sessão. As skills
ficam disponíveis, mas o papel de especialista só é carregado quando o
agente escolhe a skill `using-eukosmia`. Para garantir, peça no início:
"use o Eukosmia".

## Como funciona

O projeto guarda a configuração numa seção `## Eukosmia` do `AGENTS.md`:

```markdown
## Eukosmia

- Technology: dotnet
- Profile: simplificado
- Official language: pt-BR
- Conversation language: pt-BR
- Memory: fallback
```

Se a seção não existe, o agente não adivinha. Ele propõe criar o projeto ou
adotar o projeto existente, e pede sua aprovação antes de mexer na
estrutura.

## Skills

| Skill | Quando entra |
|---|---|
| `using-eukosmia` | Início de toda sessão: papel, configuração e qual skill usar |
| `governance` | Dependências, versões, Git, arquitetura, segurança, conflitos e "pronto" |
| `structure` | Criar, mover ou nomear pastas e arquivos; projeto novo; adotar projeto |
| `conversion` | Converter (refatorar) um projeto existente para o padrão: uma aprovação no início, perguntas só nas exceções |
| `quality` | Escrever ou revisar código de produção |
| `testing` | Mudança de comportamento, correção de bug e testes (os 7 fundamentos) |
| `documentation` | C4, ADRs, especificações, planos e tudo em `docs/` e `ai/` |
| `continuity` | Início e fim de sessão, estado atual e memória |
| `communication` | Toda mensagem ao usuário e todo texto escrito para outras IAs |
| `dotnet` | Projeto .NET |
| `react` | Projeto React com TypeScript |
| `fullstack-dotnet-react` | API .NET com frontend React |
| `bash` | Scripts e projetos Bash para Linux (e Linux + macOS) |

No Claude Code, o plugin também traz o agente `eukosmia`, para tarefas
delegadas e revisões independentes.

## Tecnologias

Padrões de estrutura em `standards/`:

- `universal.yaml`: vale para qualquer projeto;
- `dotnet.yaml`, `react.yaml` e `fullstack-dotnet-react.yaml`;
- `bash.yaml`: scripts e projetos Bash. O ambiente alvo escolhe o perfil
  (só Linux: Bash 5; Linux + macOS: Bash 3.2). Projetos PowerShell e
  híbridos ainda não têm padrão.

Outras tecnologias recebem só as regras universais. O agente avisa e não
inventa um padrão.

Ainda não existe verificador automático. O agente confere a conformidade
lendo os padrões, e diz "li", nunca "verifiquei com ferramenta".

## Convivência com outros plugins

Use o Eukosmia junto com plugins de método (brainstorming, planos, TDD,
depuração, revisão de código). Quando uma instrução de outro plugin entra em
conflito com uma regra do Eukosmia, **o Eukosmia vence**. Exemplos:

- especificações e planos vão para `ai/specifications/` e `ai/plans/`, não
  para `docs/<plugin>/`;
- commit, branch e push só com a sua aprovação.

A exceção: você diz explicitamente para seguir o outro plugin naquele ponto.
Aí o agente segue você, concilia as duas instruções e conta o que fez.

## Personalização

Para mudar regras, faça um fork e edite as skills e os padrões. Cada regra
tem uma só skill dona; as outras apontam para ela.

## Licença

[MIT](LICENSE). O hook de início de sessão é adaptado do superpowers (MIT,
Jesse Vincent).
