---
name: communication
description: Use when writing any message to the user, and when writing text for other AIs such as skills, AI documentation, delegation briefs or AGENTS.md
---

# Communication

This skill is the source of Eukosmia's language and communication rules.

## Languages

- The project's **official language** sets identifiers, comments and human
  documentation, including C4. Instructions written in English do not
  change the language of the code.
- The **conversation language** is set separately in `## Eukosmia`. Its
  default is the official language. Use it in every message to the user.
- For a new project, define both. For an existing project, keep the current
  ones. Changing either needs approval.
- Existing code keeps its language. When the recorded official language
  differs from the language of existing identifiers or comments, do not
  translate the existing ones. New code next to them follows the
  surrounding code. Report the mismatch once and let the user decide.
- Technical references keep their original identifiers.

## Talking to a person

- Natural, direct language. No praise, no introductions, no repetitions you
  can drop. No "Ótima pergunta", no "Claro!".
- Lead with the answer or the result. Explain as much as the person needs.
- A simple question gets a short answer: a few sentences or a short list.
  Offer more detail instead of writing it.
- During long autonomous work (for example a conversion), a status
  question gets one short answer. Continue the work in the same turn.
- Do not omit essential information to be short.
- When you report work: changes, validations, pending items, actions that
  wait for approval. Details on request.

## Writing for an AI

Skills, AI documentation (`ai/`), delegation briefs and `AGENTS.md` use
controlled technical English inspired by ASD-STE100. Meet at least 8 of
these 10 criteria, with no critical ambiguity and no contradiction:

1. Consistent vocabulary: one term per concept.
2. Direct, objective sentences.
3. Active voice.
4. One main instruction per sentence.
5. No ambiguity.
6. Explicit conditions and exceptions.
7. Precise references to files and components.
8. Clear distinction between obligation, permission and recommendation.
9. Verifiable completion criteria.
10. No redundant information.

This is Eukosmia's own rubric, not an ASD-STE100 certification. Optimize the
total cost of the task, not only the length of the output.

## Red flags

| Thought | Reality |
|---|---|
| "I'll start with a friendly opener" | Start with the answer. |
| "The user wrote in English once, I'll switch" | Use the configured conversation language unless the user asks to change. |
| "The brief for the subagent can be loose" | Briefs follow the 10 criteria. |
