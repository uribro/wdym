# The guides behind wdym

`wdym` follows the prompting guides the model vendors publish themselves. This page lists what it takes from each one, and which old habits it removes because those guides say current models no longer need them.

Last checked: 30 November 2026. The guides change with each model release, so when you name a target model and the assistant can browse, `wdym` checks the current page before it judges anything model-specific.

## What the guides agree on

These hold across all three vendors, and they are the core of what `wdym` adds:

- Say clearly what you want, including the format and limits of the answer.
- Give the context and the reason behind a request.
- Use a few varied examples when format or tone matters.
- Separate instructions, context, and input with clear delimiters such as XML tags or Markdown headings.
- With long material, put the material first and the question at the end.

## What wdym removes

Habits that used to help and now get in the way. `wdym` takes them out of the new prompt and tells you in one line what it removed.

| Old habit | What the guides say now |
|---|---|
| Shouting: `CRITICAL`, `MUST`, capitals, `!!!` | Anthropic: recent models over-apply a shouted rule, so use plain wording. Google: be direct and avoid overly persuasive wording with Gemini 3. |
| "Think step by step", or a hand-written reasoning plan | OpenAI: give a reasoning model the goal, not the steps. Google: models already reason internally. Anthropic: a general instruction beats a prescribed plan. |
| Pushing for effort: "be extremely thorough", "if in doubt, use the tool" | Anthropic: current models are already proactive, and these lines make them overdo it. |
| Repeating the same rule several times for emphasis | Follows from the points above: once, plainly, with the reason. |

Some habits depend on the model, so `wdym` only changes them when you name a target:

- **Prefilled answers.** Anthropic no longer supports prefilling the last assistant turn on its recent models. Google still suggests a response prefix to steer format.
- **"Verify your answer before finishing."** Helps on many models. Anthropic says to remove it on at least one recent model that already checks its own work.
- **Step-by-step detail.** OpenAI says its reasoning models want a goal, while its GPT models do best with explicit, precise instructions.

## Sources

- Anthropic: [Prompting best practices](https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices)
- OpenAI: [Prompt engineering](https://developers.openai.com/api/docs/guides/prompt-engineering)
- Google: [Prompt design strategies](https://ai.google.dev/gemini-api/docs/prompting-strategies)

This is an independent summary. It is not written or endorsed by any of these companies.
