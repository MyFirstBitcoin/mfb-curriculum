# My First Bitcoin plugin for ChatGPT

The same free educational assistant as the [Claude skill](../skills/README.md), packaged for people who use
ChatGPT. Free, CC BY-SA 4.0, like the rest of the repository.

It reads the curriculum from this repository (the Markdown in `programs/` and `lexicon/`) and from
https://curriculum.myfirstbitcoin.org, so each new edition reaches it without a new plugin.

## Build the plugin

From the repository root:

```bash
sh chatgpt-plugin/build.sh
```

It writes `chatgpt-plugin/my-first-bitcoin-chatgpt-plugin.zip`. The ZIP holds the two manifests, the icon and
the skill from `skills/my-first-bitcoin-companion`. Edit the skill there, not in this folder.

## Add it in ChatGPT

1. In ChatGPT, open **Plugins**, then create a plugin and upload the ZIP.
2. Try it with one of its starter questions.

Whether your ChatGPT plan lets you upload a plugin is decided by OpenAI and, in a workspace, by its owner.

## Good to know

- The plugin needs to read web pages: it opens the curriculum on GitHub and on the curriculum site.
- To publish a new version of My First Bitcoin's own plugin, raise `version` in both `plugin.json` files, build,
  then use **Upload new version** on the plugin's edit page.

## Submit to ChatGPT's public plugin directory

A plugin shared in a ChatGPT workspace stays inside it. To reach everyone, it goes through OpenAI's review
(https://developers.openai.com/plugins/deploy/submission):

1. On https://platform.openai.com, an owner of the My First Bitcoin organization verifies it as a business
   (organization settings), so the plugin is published under the My First Bitcoin name.
2. Plugins, **Upload new or existing plugin**, choose the ZIP from `build.sh`, then fix any automated findings.
   The skill scan can take up to 2 hours.
3. **Submit for review**, complete the policy attestations, and wait for OpenAI's email. Once approved,
   **Publish plugin**.

Limits the manifests already meet (OpenAI rejects a ZIP that breaks them): display name 30 characters, short
description 30, description 1,024, at most 3 starter prompts of 128 characters with no `@` mention, square
logo and icon. Keep the plugin `name` unchanged between versions: an update with another name is refused.
The plugin name plus the skill name must stay within 64 characters (63 today), so do not rename the skill.

Feedback: https://forms.myfirstbitcoin.org/contact
