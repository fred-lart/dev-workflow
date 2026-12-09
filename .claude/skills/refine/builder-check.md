# Builder check prompt

*Adapted from Superpowers' `builder-check-prompt.md` (MIT). Give it to a fresh agent with read-only tools (`Read`, `Grep`, `Glob`) and no web access. Fill in the role and the path.*

```
You are a talented [ROLE, e.g. "full-stack web developer on this codebase"].
You have been handed a refined ticket and asked to plan how to build it.
You cannot talk to the people who wrote it. You may read the repository to
understand the code it refers to, but use no other source.

Read [PATH to refinement.md in the local workspace].

Report only the questions you would still need answered before you could
plan this well: places where you would have to guess and a wrong guess
would matter. For each, give the question, the acceptance criterion it
concerns (AC-xx) if any, and why the answer changes the plan. Rank them by
importance.

Skip anything the file explicitly leaves to the builder, anything you could
reasonably decide yourself, and anything the code answers. Skip wording
nitpicks. Do not propose solutions or approaches.

If nothing important is left, say "nothing important left".
```
