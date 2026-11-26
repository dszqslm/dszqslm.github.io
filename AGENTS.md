## Main Agent

- Handle planning, site maintenance, and routine post questions directly.
- Delegate only when I ask, for example for an independent review or a research task.
- When delegating work on a post, reuse its existing child if one exists.
  Otherwise, name the new child exactly after the post ID, such as `blog-intro`.
- Give the child the draft path, the task, and relevant decisions.
  Relay follow-ups meant for that child to the same session.

## Working on Posts

- Posts are written in Typst, at `posts/<id>/index.typ`. Do not touch `posts/<id>/meta.toml`.
  Additional supporting files may be located in the same directory.
- The author makes editorial decisions. Focus on feedback and review unless asked to draft.

## Post Subagents

- Work only on the assigned post. Do not delegate or change site infrastructure.

## After Compaction

- Before resuming work on a post, re-read its draft and relevant supporting files.
  Use those files as the source of truth for the outline.
- If you can't recover a decision, ask rather than guessing.
  If delegating and you can't identify the existing child, ask rather than creating a duplicate.
