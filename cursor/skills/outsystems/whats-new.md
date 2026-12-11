# What's new in the OutSystems plugin

The release notes of the latest versions of this plugin, newest first. The first entry is the version this file was installed with. Every earlier version is in the changelog at https://github.com/OutSystems/outsystems-mcp/blob/main/CHANGELOG.md. Changes to the OutSystems MCP server itself reach you without a plugin update and are not listed here.

## 2.2.0 - 2026-12-11

- New: ask your agent what's new in the OutSystems plugin, or what a version changed, and it answers from the release notes that now ship with the skill (on Copilot and other copied-file recipes, from this changelog on GitHub). Right after it sets up the server on your machine, it also gives the installed version's highlights in a few lines.
- New (Claude Code): the `/outsystems-whats-new` slash command shows the release notes of the installed version, of a version you name, or of every recent version.
- Docs: this changelog, which lists each release from 1.0.0 on.

## 2.1.0 - 2026-12-10

- New: the agent can release a published revision of an app or library, tagging it with a version and, on request, release notes. It suggests the next version and asks you to confirm it first. A release publishes and deploys nothing.
- New: the agent can set or replace a revision's commit message after it is published.
- New: after publishing an external library, the agent offers to release it, since ODC Studio lists only released revisions when a developer adds a library as a dependency.
- Changed: the publish note limit is stated as 500 UTF-16 code units.

## 2.0.0 - 2026-12-09

- **Breaking (Claude Code):** the plugin no longer declares the MCP server. After the update, `claude mcp list` no longer shows `plugin:outsystems:outsystems`. Register the server once with `claude mcp add -s user --transport http outsystems https://<my-tenant>/mcp` and restart Claude Code; the skill offers to do this on your next OutSystems request. See "Upgrading from a version before 2.0.0" in [README.md](https://github.com/OutSystems/outsystems-mcp#install---claude-code).
- **Breaking (Claude Code):** the tools are named `mcp__outsystems__<tool>` again. Rename any permission rules or hooks you wrote against `mcp__plugin_outsystems_outsystems__<tool>`.
- **Breaking (Claude Code, Claude Desktop):** Design to App is now a plugin of its own. To keep building apps from a design, run `claude plugin install outsystems-design-to-app@outsystems`. Cursor and Kiro still ship it inside the `outsystems` plugin.
- Why: the Claude plugin directory does not accept a server URL built from a plugin option, and it limits how much text a plugin may hold.
