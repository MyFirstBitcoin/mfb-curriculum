# Skills

Ready-made assistants built on this curriculum, for people who use Claude. Free, CC BY-SA 4.0, like the rest of
the repository. For ChatGPT, the same assistant is packaged as a plugin: see [chatgpt-plugin](../chatgpt-plugin/README.md).

| Skill | What it does |
|---|---|
| [my-first-bitcoin-companion](my-first-bitcoin-companion/SKILL.md) | A free educational assistant for learners and educators: explains Bitcoin from our guides, points to the right module, activity or lexicon entry, and to the right place in the My First Bitcoin community. Bitcoin only, educational content only. |

A skill is a folder with a `SKILL.md` file in it.

## Add a skill in the Claude apps (web and desktop)

1. Make a ZIP of the skill's **folder**, not of the files inside it. The ZIP must contain
   `my-first-bitcoin-companion/SKILL.md`. From the `skills` folder:

   ```bash
   zip -r my-first-bitcoin-companion.zip my-first-bitcoin-companion/
   ```

2. In Claude, make sure code execution is on: **Settings > Capabilities**, "Code execution and file creation".
   On a Team or Enterprise plan, your organization's owner decides this.
3. Go to **Customize > Skills**, click **+**, then **+ Create skill**, then **Upload a skill**, and choose the ZIP.

Skills work on every Claude plan. Anthropic's guide: https://support.claude.com/en/articles/12512180-use-skills-in-claude

## Add a skill in Claude Code

Copy the skill's folder into `~/.claude/skills/` (for all your projects) or into a project's `.claude/skills/`:

```bash
git clone https://github.com/MyFirstBitcoin/mfb-curriculum.git
cp -r mfb-curriculum/skills/my-first-bitcoin-companion ~/.claude/skills/
```

Then type `/my-first-bitcoin-companion` in Claude Code, or just ask about Bitcoin. Anthropic's guide:
https://code.claude.com/docs/en/skills

## Good to know

The skill reads the curriculum from this repository and from https://curriculum.myfirstbitcoin.org, so it works
best when Claude can read web pages.

Feedback on a skill: https://forms.myfirstbitcoin.org/contact
