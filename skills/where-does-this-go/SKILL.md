---
name: where-does-this-go
description: >-
  Decides which folder, repository, chat or group something belongs in, and
  whether to work in the cloud or on the computer. Use when the owner asks
  "where should this live", "is this the right chat", or before creating a new
  project folder or repository.
license: MIT
metadata:
  version: "8.0.0"
  compatibility: "agentskills-v1 (Antigravity, Claude Code, Claude.ai)"
---

# Where does this go?

Use for any "where should this live?" question, and before creating a project
folder or repo.

## Look first

Check the folders on disk, the repos on GitHub and the existing chat groups
before answering. Never answer from memory, and never ask what you can look
up.

## Decide: first yes wins

1. One-off question or errand? No folder. Keep the chat in the General group.
2. A document, spreadsheet or media with no code? Cloud drive, not git. Video
   and other large files stay out of git.
3. Part of a product that already exists (same users, same purpose)? Put it
   inside that project: its repo, or its existing companion repo. No new repo.
4. A quick experiment that may be thrown away? A `_sandbox/` folder inside the
   projects folder.
5. A new product (its own users, purpose or release schedule)? New folder and
   private repo in the projects folder.

## Conventions for new work

- One project, one folder, one repo, under one projects folder (for example
  `~/Projects/<name>`), lowercase-with-dashes.
- Each project has `AGENTS.md` / `CLAUDE.md` (how to work on it) and
  `PROJECT_STATE.md` (where it stands).
- Split into two repos only when the parts are released or secured separately.
  Say which one holds the shared rules.
- Do not move an existing project just to tidy up. Move only if the current
  spot causes a real problem, after checking what points to that path.

## Chats

- Name: `[Project] what gets done`. One goal per chat.
- Group by project, plus one General group.
- A chat started from inside another chat is tucked under it and follows its
  group, whatever its project. Start project work from that project's chat or
  a fresh one, not from a General chat.
- Group and chat names use the product's current name, even if the folder
  keeps an older one.

## Cloud or local

- Cloud: the code is on GitHub and the task needs nothing that exists only on
  the computer. Good for long or parallel work.
- Local: large files, apps on this computer, or unsaved work.
- Pick one main place per project. Before switching, save and upload there,
  then get the latest here.

## When something is in the wrong place

- Files and folders: before moving an existing one, check what points to its
  path (settings, apps, scripts, instructions). Move it, update those, and
  check it still works.
- Chats on this computer: change the group and title with the app's tools.
  Cloud chats can only be moved by the owner; name the group.
- A chat's folder and cloud environment are fixed once it starts: offer a new
  chat in the right place with a short written handover.

## Answer format

State the folder, repo, chat group and cloud or local in one short block, with
one line of reasoning. Recommend one; ask only if two answers would build
different things.
