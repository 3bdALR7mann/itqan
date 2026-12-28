<p align="center"><img src="assets/banner.svg" alt="itqan - إتقان" width="100%"></p>

<p align="center"><a href="README.md">العربية</a> · <b>English</b></p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-e3b45c" alt="MIT license"></a>
  <img src="https://img.shields.io/badge/Claude_Code-0f2a26" alt="Claude Code">
  <img src="https://img.shields.io/badge/ChatGPT_Codex-0f2a26" alt="ChatGPT Codex">
  <img src="https://img.shields.io/badge/Antigravity-0f2a26" alt="Google Antigravity">
</p>

A skill for coding agents that takes a task from request to release, and only says "done" with evidence from a real run. *Itqan* (إتقان) is Arabic for doing something with mastery and care.

## Install

For Claude Code, Codex and Antigravity, on macOS or Linux:

```sh
git clone https://github.com/3bdALR7mann/itqan.git
cd itqan
./install.sh
```

Open a new session after installing.

<details>
<summary>Other ways to install</summary>

<br>

**One tool:** `./install.sh claude` for Claude Code, or `./install.sh agents` for Codex and Antigravity.

**One project:** copy `skills/itqan` into `.claude/skills/` or `.agents/skills/` inside the project.

**Claude or ChatGPT on the web:** build the ZIP from the repository folder:

```sh
cd skills && zip -r ../itqan.zip itqan
```

Then upload `itqan.zip`:

- **Claude:** turn on Code execution, then go to Customize > Skills > + > Create skill > Upload a skill.
- **ChatGPT:** go to Plugins > Skills > Add > Upload from your computer. Not every plan shows this option; use Codex if yours doesn't.

</details>

## Use

Ask for what you want as usual, or call the skill by name:

| Tool | Command |
|---|---|
| Claude Code | `/itqan` |
| Codex | `$itqan` |
| Antigravity | `/itqan` |

Examples:

- "Build a sign-in page that uses a phone number"
- "Review this screen. Does it look right?"
- "Write me a prompt for Codex that adds dark mode"
- "Here is the agent's report. What's the next step?"

## How it works

| Stage | What happens |
|---|---|
| **1. Build** | Reads the project, asks all its questions at once, and works in a separate branch |
| **2. Preview** | Runs the app with test data and tries every part that changed |
| **3. Review** | Checks 8 areas and gives a verdict: pass, pass with improvements, or rejected |
| **4. Fix** | Finds the cause before changing code, then checks again |
| **5. Merge and ship** | Merges only the version that was reviewed, with your permission |

Small tasks, such as changing a color or a line of text, skip the stages.

If you ask for a prompt instead of the work itself, the skill writes one you can paste into another agent.

## Example

We asked for a review of a function that totals a shopping cart. All its tests passed, but it subtracts the discount percentage as a fixed amount:

```js
return sum - discountPercent;
```

From Claude Code's reply, shortened and translated from Arabic:

> **Verdict: rejected**
>
> The function subtracts the discount percentage as a fixed amount, and the passing test proves nothing about the calculation.

Codex and Antigravity reached the same verdict in the same test.

## Safety

- Asks before merging, pushing, publishing or deleting your work.
- Doesn't read or copy passwords or keys without your approval.
- Never updates itself from the internet.

> [!NOTE]
> These are instructions the agent follows, not a technical lock. Keep approval prompts turned on in your tool.

## Files

| File | Contents |
|---|---|
| [SKILL.md](skills/itqan/SKILL.md) | Stages and rules |
| [prompts.md](skills/itqan/references/prompts.md) | Prompt templates and a card for moving work between chats |
| [review.md](skills/itqan/references/review.md) | Review areas and report format |

The skill's instructions are written in Arabic, and it replies in the user's language.

## License

[MIT](LICENSE)
