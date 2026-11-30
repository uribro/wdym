# wdym

**Vague in. Real prompt out.**

`wdym` helps anyone write a prompt that gets a better answer from an AI assistant. When a request is missing something that would affect the result, it scores the original and suggests a clearer version. It keeps your facts, adds what the task needs, and asks for details only you can provide.

[Install wdym](#install) · [Try it in your chat assistant](PROMPT.md)

## Demos

With `wdym` installed, write your request as usual. These examples show how an assistant can rewrite it and continue.

### From a vague bug report to a testable fix

![wdym adds a reproduction step, a narrow scope, and a test to “fix the login bug”](demo/login.gif)

### From an email idea to three clarifying questions

![wdym asks for the project and delay, the reason, and what the manager needs to do](demo/email.gif)

### From shouted rules to clear instructions

![wdym replaces “think step by step” and shouted rules with concrete steps and explains what it removed](demo/old-habits.gif)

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

**Chat assistants.** Open [`PROMPT.md`](PROMPT.md), copy everything below the line, and paste it into your assistant's custom instructions. Then write requests normally. Clear messages get a normal answer, while requests that would benefit from a rewrite get a prompt score and an explanation of what is missing and a copyable **Try this prompt instead** rewrite before the assistant asks for details or continues. Use `wdym:` only for a standalone prompt review.

**Codex Cloud.** Paste the same instructions into **Personalization → Edit Codex custom instructions**. Start a new Codex chat and write normally. For a local Codex project, use the `AGENTS.md` installation above.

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

The demos show illustrative outputs. Your assistant’s wording may vary.

This is an independent project, not affiliated with or endorsed by any model vendor.

## License

MIT
