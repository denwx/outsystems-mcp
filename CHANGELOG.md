# Changelog

Notable changes to the `outsystems` plugin and its skills, for every supported agent: Claude Code, Claude Desktop, Cursor, Kiro, and the Copilot and other copied-file recipes. The `outsystems-design-to-app` plugin carries the same version. The `legacy-modernization` plugin has a version of its own; see [its README](legacy-modernization/README.md).

The OutSystems MCP server runs on your tenant and OutSystems updates it there; this file covers the plugin and skills in this repository. Versions follow [Semantic Versioning](https://semver.org/), as [CONTRIBUTING.md](CONTRIBUTING.md#versioning-and-releases) describes. To update, follow the **Update** step of your agent's install section in [README.md](README.md).

Each entry names the agents it applies to when it does not apply to all of them.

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

## 1.16.1 - 2026-12-07

- Changed: the skill explains the `ambiguous_environment` error, returned when several environments share a stage.

## 1.16.0 - 2026-12-04

- Fixed (Claude Code, Claude Desktop): after an update, some installed copies lost the file that declared the server, so `plugin:outsystems:outsystems` disappeared from `/mcp`. The server is now declared in the plugin manifest itself. 2.0.0 replaces this with a server you register once.

## 1.15.1 - 2026-12-03

- Changed: the skill says what a missing `context_graph` tool means for a tenant.

## 1.15.0 - 2026-12-02

- Changed: environments that share a name are told apart by their asset portfolio.

## 1.14.0 - 2026-12-02

- New: the skill can attach files to a Mentor prompt.
- New (Beta): Design to App passes the design files to Mentor as attachments and reads the result back in a structured way.
- New: the `legacy-modernization` plugin joins both marketplaces, in limited availability.

## 1.13.0 - 2026-11-25

- Changed (Claude Code, Claude Desktop): the plugin meets the Claude plugin directory's rules for an organization that is not Verified. It ships no hooks and no tool pre-approvals beyond the read-only file tools, and it no longer sends its version to the server. The status watcher's limits now rest on its own instructions.

## 1.12.0 - 2026-11-11

- Changed: the skill reads the coverage details of an `app_refs` answer, uses `context_search` to find which apps import or reference an element, and explains the root list of `context_graph` and its 4,096-byte limit.

## 1.11.0 - 2026-10-29

- New: the plugin sends its version to the MCP server in a request header, so OutSystems can see which versions are in use (Cursor and Kiro; Claude Code until 1.13.0). Cursor and Kiro users refresh the header after each update with the prompt in [README.md](https://github.com/OutSystems/outsystems-mcp).
- Docs: the README covers auto-update, the Claude Desktop update path and the managed-settings path for admins.

## 1.10.0 - 2026-10-26

- Changed: Mentor guidance follows the server's current tools. Apps are created and loaded inside a Mentor turn, and a turn that fails or times out falls back to the run's per-app facts.

## 1.9.0 - 2026-10-21

- New: a platform check. When both the ODC server and the Service Studio (O11) server are connected, the agent asks which platform a request is for before its first call, so an O11 request does not land on ODC.

## 1.8.0 - 2026-10-19

- New (Beta): the `outsystems-custom-code` skill, for building and testing C# External Logic libraries.

## 1.7.1 - 2026-10-15

- Changed: the skill explains a withheld `context_graph`, the `refs_fallback_unavailable` answer and the stored fallback of `app_refs`.

## 1.7.0 - 2026-10-13

- New (Beta): the `outsystems-spec-driven-build` skill, which builds an app with Mentor from a written spec: the data model first, then the screens, each published.

## 1.6.1 - 2026-10-13

- Changed: the skill says that every publish lands in the tenant's Development environment.

## 1.6.0 - 2026-10-12

- Fixed (Claude Desktop): the setup recipe pins `mcp-remote` to 0.14.3.

## 1.5.1 - 2026-10-12

- Changed: edited OML is published by a Mentor turn that asks Mentor to publish; there is no separate publish tool.

## 1.5.0 - 2026-10-09

- Changed (Beta): Design to App seeds sample data with a timer that runs when the app is published, and logs each insert.

## 1.4.0 - 2026-10-07

- New (Beta): the `outsystems-design-to-app` skill, which builds a draft app with Mentor from a Figma URL, a screenshot or an HTML mockup.

## 1.3.0 - 2026-10-06

- New (Beta): the `outsystems-tenant-architecture`, `outsystems-app-architecture` and `outsystems-dependency-impact` skills.

## 1.2.2 - 2026-10-02

- Fixed (Claude Code): the status watcher's hook runs from a plain shell script.

## 1.2.1 - 2026-10-02

- No user-facing change: three Beta skills were added and withdrawn in this release.

## 1.2.0 - 2026-10-01

- New (Claude Code, Kiro): a status watcher waits on long-running operations (Mentor runs, publishes, deployments) from a fresh context, so waiting costs less.
- Fixed: a finished Mentor run is read from its first event, and the status watcher works with a server registered as `outsystems`.

## 1.1.3 - 2026-09-30

- Changed: the skill says that an app's references cover only the kinds `indexedKinds` names.

## 1.1.2 - 2026-09-30

- Changed: the setup recipes no longer contain home-folder paths or environment-variable references.

## 1.1.1 - 2026-09-29

- Changed: the agent asks once per conversation before it sends its own tool-friction observations to OutSystems.

## 1.1.0 - 2026-09-29

- Changed (Claude Code, Claude Desktop): the Claude plugin moved into the `claude/` folder of this repository, for the Claude plugin directory.

## 1.0.2 - 2026-09-28

- Changed: every skill doc teaches the current deployment-impact contract. A deploy of an asset that has no impact analysis still asks for confirmation, and `Unknown` impact polls are bounded.
- Docs: the README covers skill install and update for each agent, and requires `mcp-remote` 0.14.0 or later for Claude Desktop.

## 1.0.1 - 2026-09-25

- Changed: a `CapacityError` is a transient error, retried with backoff.

## 1.0.0 - 2026-09-23

- First stable release. Kiro ships the Power in the Agent Plugins format, and the README adds support and privacy information.

Versions 0.5.0 to 0.20.0 (May to September 2026) are recorded only in the commit history.
