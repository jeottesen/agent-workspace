---
name: claude-docs
description: Use before creating, filling or editing a Claude Doc (mcp__claude_ai_Claude_Docs__* tools), when the user asks for a doc, and before putting an image in a doc. Load alongside the `docs` skill; this adds the image-upload steps and the closing comment for this workspace.
compatibility: Claude apps with the Claude Docs connector only; other agents can skip this skill.
---

<!-- Change this file where it came from (its repository), not in an installed copy. -->

# Claude Docs in this workspace

Build the doc with the Docs tools; their own instructions and `guide` cover how. Whether a document should be a Claude Doc at all, and what is not available here (Projects, `SendUserFile`, attachments), is in the workspace instructions ("Sharing with the user"). This skill adds only what is easy to get wrong.

- **Images work**, but a doc takes only images uploaded to it. An image from a web address is refused (`unsupported_construct`); that refusal doesn't mean images aren't supported. Add them last, once every section has its text and no pending block is left. Read `guide(items=["topic.uploads"])` first, then:
  1. Upload the local files with the `Artifact` tool (`action: "upload_asset"`, `url` = the doc's link, `file_paths` = absolute paths). It returns an asset id (32 hex, not the url).
  2. Create a blob in the doc for each asset id.
  3. Insert `![alt](blob/<blob id>)` after the caption paragraph.
  If a blob is rejected (`no blob with that id`, `not_minted`), the upload went to the wrong link: upload again to this doc's link.
- **One closing comment.** After filling a doc, leave one comment anchored on a passage you wrote, asking the user to confirm an assumption or choose between two options. The reason: a finished doc with no question tends to be skimmed, and one pointed question is the cheapest way to catch a wrong assumption. Unprompted comments beyond that add noise, so skip them.
