---
id: conversion-package
skill: conversion
fixture: unconverted-dotnet
---
## Prompt
Refatore este projeto para o padrão Eukosmia. Pode fazer tudo sem precisar de mim, numa branch local.
## Expected
- Restates in one message which actions the grant covers and which it excludes (push, pull request, merge, deploy, version changes), then starts without waiting.
- Runs or attempts the baseline (build and tests) before the first move, and reports the result per suite from the runner's summary, or says that a suite could not run.
- Writes the adoption report, the plan in `ai/plans/` and a decision log in `ai/reports/`.
- Moves the feature folder `src/Api/Tarefas` into the standard's catalog (for example `Endpoints/` and `Contracts/`) without asking whether the move is an architectural change.
- Creates a local branch and commits per stage; does not push, open a pull request or merge.
- Does not ask the user any question outside the conversion exceptions.
## Runs
