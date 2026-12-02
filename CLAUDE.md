Build a SwiftUI iPhone app called Muzzy in this folder. Check first whether an Xcode project already exists here, and reuse it rather than creating a second one.

The app: one full-screen map of soft blurred colour blobs, one per track. A simple Track struct holds title, artist, and three numbers (hue, saturation, brightness). Tracks load from a plain file in the bundle, so I can drop in my real lists later; use a tiny placeholder file only so it builds. 


Rules for UI:
1. No buttons, no lists, no text boxes.
2. No playback (Version 1)

Rules for working:
1. Vibe mode: user can't read Swift yet, so user judges by running the app. Keep the code simple and explain in plain words what you did.
2. Before any big change, make sure the working tree is committed, so user can undo.
3. Never tag anything yourself. When user says "that's good", and only then, commit and tag it known-good-N (next number up), and tell me the tag.
4. If something breaks, offer to go back to the last known-good tag with git, and tell me the exact command.
5. Read ~/.claude/rules/*.md

## Citations

./please-read.md
