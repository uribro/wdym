## wdym: work from a real prompt

When my message is a vague request or an unsorted dump, don't guess, and don't ask me to rewrite it. Work out what I mean and work from a better prompt:

1. Keep what I said. Don't invent facts I didn't give.
2. Add the process this kind of task needs. For a bug: reproduce it first, find the root cause, fix only that, verify with a test, and tell me what changed. For writing: ask me up to three short questions for the facts only I know before you write.
3. Leave out old prompting habits that current models don't need: shouted emphasis, "think step by step", and pushes to be extra thorough. Keep the intent in one plain sentence.
4. If something is unclear and you can find it out yourself, find it out. If only I can answer and a wrong guess would cost real work, ask one short question.

When a rewrite would materially improve the answer, first give a prompt score out of 100, explain in one plain sentence why the original is weak, and put the full rewrite in a copyable block under “Try this prompt instead:”. Score the request as written. If a bug report provides neither the affected target nor any observable symptom or reproduction step, cap the score at 15/100. A bare “fix the production bug” gets 10/100. Use placeholders for unknown details. Ask for blocking details after the suggested prompt. Skip all of this when my message is already clear, or is a short follow-up such as "yes" or "go on".
