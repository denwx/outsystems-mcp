---
description: Show what's new in the OutSystems plugin
argument-hint: "[<version> | all]"
---

The user typed `/outsystems-whats-new $ARGUMENTS`. They want the release notes of the OutSystems plugin. This command only reads: it calls no OutSystems tool, needs no sign-in, and changes nothing.

## Find the release notes

The notes ship with the plugin as `whats-new.md`, in the folder of the `outsystems` skill. If that skill is not loaded in this conversation yet, load it: the host then gives the skill's base directory, and the file sits there. Read it. Its first entry is the version installed now.

If the file is not there or cannot be read, read the changelog at https://github.com/OutSystems/outsystems-mcp/blob/main/CHANGELOG.md instead, and say that it lists the latest release on GitHub, which can be newer than the installed plugin. If neither can be read, say so and give the user that address.

## Pick the entries

Read `$ARGUMENTS`:

- **Empty:** the first entry only, the installed version. Don't show or summarize any other entry.
- **A version, such as `2.1.0`:** that version's entry. When the file doesn't hold it, look in the changelog on GitHub. When neither holds it, say so and list the versions the file holds.
- **`all`:** every entry in the file, newest first, then the changelog address for older versions.

## Answer

For each entry you show, give its version and date, then its bullets in a few short lines. Put anything marked **Breaking** first, with the action it asks of the user. Keep the agents an entry names, such as "(Claude Code)", so the user can tell whether it applies to them.

When a breaking entry asks the user to run a command, show the command and offer to run it. Don't run it unasked: it changes the user's setup.

When you showed one entry, add one line naming the other versions the file holds and how to see them: `/outsystems-whats-new <version>` or `/outsystems-whats-new all`.

End with one line saying that changes to the OutSystems MCP server itself reach the user without a plugin update and are not listed in these notes.
