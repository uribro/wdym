# wdym

**Vague in. Real prompt out.**

You type `fix the login bug`, and your agent guesses. `wdym` ("what do you mean?") sits in between. It turns a vague prompt or a messy dump into a real prompt, and you don't fill in a form to get there.

It keeps what you said, adds what a good prompt of that kind needs, and leaves the finding out to the model. It is not tied to one assistant.

## Install

**Claude Code.** One command installs the skill and the always-on hook:

```
/plugin install wdym --marketplace uribro/wdym
```

On older versions, use two:

```
/plugin marketplace add uribro/wdym
/plugin install wdym@wdym
```

**Any coding agent that reads `AGENTS.md`.** Run this in your project:

```bash
curl -fsSL https://raw.githubusercontent.com/uribro/wdym/main/install.sh | bash
```

It adds a short rules block to `AGENTS.md`. If your tool reads a different instructions file, name it with `bash -s -- --file path/to/file.md`. To take the block out again, use `bash -s -- --remove`. The script is short, so read it first if you prefer.

**Chat assistants.** Open [`PROMPT.md`](PROMPT.md), copy everything below the line, and paste it into your assistant's custom instructions.

## What it looks like

Once it is installed you type the way you always do. There is no command to remember.

### Three vague words

You type:

```
fix the login bug
```

Your agent answers:

> Working from:
>
> ```
> Fix the login bug.
>
> Reproduce it first. If it is unclear which bug, stop and ask me.
> Find the root cause and explain it in a sentence.
> Fix only that. No refactoring.
>
> Done means: a test that fails before the fix and passes after.
> Finish with what you changed and why.
> ```
>
> Reproducing the login bug...

Nothing to fill in. You did not say which login or since when, so the prompt tells the agent to find out, and to stop and ask if it can't.

### A brain dump

You type:

```
ok so login is broken again, the google one, it just throws me back to
the login page, email works fine i think, started yesterday after we
merged something, dont go refactoring everything like last time just
fix it, and make sure tests pass before you say done
```

Your agent answers:

> Working from:
>
> ```
> Bug: logging in with Google sends me back to the login page.
> Works: email login, as far as I know.
> Since: yesterday, after a merge.
>
> Reproduce it first, then find the root cause and tell me what it is.
> Fix only this bug. No refactoring.
>
> Done means: all tests pass. Finish with what you changed.
> ```

Every fact is yours. `wdym` sorted them and added the first step and the report.

### An everyday prompt

You type:

```
write an email to my boss that the project will be late
```

Your assistant answers:

> Working from:
>
> ```
> Write an email to my manager saying the project will be late.
>
> Before writing, ask me up to three short questions: which project and
> how late, why, and what I want from them.
>
> Keep it direct and calm. Under 120 words, with a subject line.
> ```
>
> 1. Which project, and how late?
> 2. What is the reason?
> 3. Are you informing them, or asking them to approve a new date?

Here the facts matter and only you have them, so it asks before it writes instead of inventing them.

### A prompt written the old way

You type:

```
Think step by step. IMPORTANT: you MUST fix the login bug!!! Be
extremely thorough and NEVER skip anything.
```

Your agent answers:

> Working from:
>
> ```
> Fix the login bug.
>
> Reproduce it first. If it is unclear which bug, stop and ask me.
> Find the root cause and explain it in a sentence.
> Fix only that. No refactoring.
>
> Done means: a test that fails before the fix and passes after.
> Finish with what you changed and why.
> ```
>
> Removed: the capitals, "think step by step", and "be extremely thorough". Current models reason without being told to, and tend to overdo a shouted rule.

## Demos

### From a vague bug report to a testable fix

![wdym adds a reproduction step, a narrow scope, and a test to “fix the login bug”](demo/login.gif)

### From an email idea to three clarifying questions

![wdym asks for the project and delay, the reason, and what the manager needs to do](demo/email.gif)

### From shouted rules to clear instructions

![wdym replaces “think step by step” and shouted rules with concrete steps and explains what it removed](demo/old-habits.gif)

## On demand, with a score

You can also hand `wdym` a prompt you plan to use somewhere else, such as a system prompt for a product. Ask it to fix the prompt, or run the `wdym` skill on it. You get the reworked prompt, plus a score for the original:

> **Agent prompt · was 35/100**
>
> Missing: which bug, how far to go, and when it counts as done.

The scale: 85 and up is ready to use, 65 to 84 works but leaves quality on the table, below 65 is likely to produce the wrong thing. When a prompt could mean clearly different things, you get one variant per plausible meaning.

## How it works

`wdym` expands the intent, not the facts. A weak prompt is missing facts only you know, and process that any good prompt of its kind needs. The second part it can add by itself.

1. **Keep.** Everything you said stays, and it never invents a fact.
2. **Add.** A gap the model can close becomes an instruction, such as "reproduce it first, and ask me if it's unclear". What each kind of prompt needs differs: a bug fix needs a first step and a definition of done, an email needs the facts.
3. **Ask.** What only you know becomes a question, and only when a wrong guess would cost real work.
4. **Remove.** Habits that used to help and now get in the way come out: `CRITICAL` and `MUST` in capitals, "think step by step", "be extremely thorough". It tells you in one line what it removed and why.

The always-on part is one short text file, [`RULES.md`](RULES.md). The Claude Code hook and the installer for other agents both use that same file.

## Built on the vendors' own guides

The rules come from the prompting guides that Anthropic, OpenAI, and Google publish for their own models. [`GUIDES.md`](GUIDES.md) lists what `wdym` takes from each, which old habits it removes, and where the vendors disagree. When you name a target model, it follows that vendor's guidance.

## Limits

- It reworks the text of a prompt. It cannot tell you whether the result works. For anything that runs in production, test it on real inputs.
- It never invents facts, so a prompt that depends on facts you did not give will ask for them or tell the model to find them.
- The rules add a few lines of context to every message, which costs a small number of tokens each time.
- Many coding agents read `AGENTS.md`, but not all of them. Check which instructions file your tool reads, and point the installer at it with `--file`.
- Scores come from a model reading a rubric, so expect a few points of variation between runs.

The example outputs above are illustrative; your wording will differ.

This is an independent project, not affiliated with or endorsed by any model vendor.

## License

MIT
