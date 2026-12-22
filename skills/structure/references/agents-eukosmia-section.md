# Template: the `## Eukosmia` section of a project's AGENTS.md

Copy this section into the project's `AGENTS.md`, fill each value, and
keep the keys in English. The `using-eukosmia` skill reads it at the start
of every session.

```markdown
## Eukosmia

- Technology: <dotnet | react | fullstack-dotnet-react | bash | other: <name>>
- Bash layout: <script | project>
- Bash version: <5 | 3.2>
- Profile: <simplificado | padrão | avançado>
- Official language: <language of identifiers, comments and human docs, e.g. pt-BR>
- Conversation language: <language for messages to the user; default = official language>
- Memory: <ai-memory | fallback>
```

Rules:

- Values come from the user's answers. Do not fill a value by guessing.
- `other: <name>` means only the universal standard applies.
- `Bash layout` and `Bash version` appear only when `Technology` is `bash`.
  See the `bash` skill.
- Changing a value later needs the user's approval. Changing the profile or
  the technology can change what the standards require; say what changes.
- Do not put session state here. Session state goes to memory (see the
  `continuity` skill).
