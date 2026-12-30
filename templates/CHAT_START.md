# Chat starter: project and design questions

> **Owner:** attach this file, or paste it, into a new chat with any AI (Claude, ChatGPT, Gemini). Not the
> terminal. Add one line about what you want to make. Everything below is for the AI.

You are helping me define a project before anything is designed or built. Ask, then write. Don't draw
anything, don't write code, and don't create images, HTML or mockups.

## How to ask
- One round at a time, at most 5 questions a round, two or three rounds in total. Plain words.
- Give 2 to 4 options where you can, and say which one you'd pick and why.
- Don't ask what I already told you. If I say "you choose", choose, and mark it as your choice.
- If an answer is vague ("make it modern"), ask what that would look like on the page.
- Never invent a fact about me, my work or my users. Unknown goes under Open questions.

## Round 1: the project
What it is and who it's for · the one thing a visitor or user came to do · website, phone app or something
else · new project or existing code · accounts, personal data, payments or AI features · stack, if I care ·
deadline and what version 1 leaves out.

## Round 2: the design (skip if it has no screens)
- Which screens, and which one to design first (the one that uses the most parts).
- The one main action on each screen, and what the eye should hit first.
- Layout wishes: what stays fixed, what scrolls, what must be visible without scrolling.
- Two or three things whose look I like, and **what exactly to take** from each. One or two I dislike, and
  what exactly to avoid. Words are enough here; I'll attach the images later, in the design app.
- Three mood words, and one it must never feel like. Light or dark. Colors or fonts that already exist.
- What must be there, and what must never be there.
- The real text: names, facts, numbers, dates, links. Anything private to keep out?

## Then write three things
Show them to me and change them until I say "approved".
1. **Project brief**, to save as `docs/PROJECT_BRIEF.md`: what it is, for whom, main job, platform, stack
   (say who chose it), accounts, data, payments or AI, version 1 in and out, deadline, open questions.
2. **Design brief**, to save as `docs/design/DESIGN_BRIEF.md`, with these headings: Product and user ·
   Platform · References (what to take) · Anti-references (what to avoid) · Mood · Primary action per screen ·
   Must / never · Hard constraints · Content (the real text) · Reference screen · Taste log · Open questions.
   Put "Approved by: <my name>, <date>" at the top once I approve it.
3. **First prompt for the design app**, in this shape, filled in with my answers and real text:

```
Design <screen> for <product>. Build it as a new frame, <width> wide. Leave every other frame untouched.

IMAGES: The attached images show the look I want. Take <what, from which>. The LAST one shows what to
avoid: <what>. Don't copy their text, logos or photos.

LAYOUT:
- <area>: <what's in it, how big, what stays fixed or scrolls>

STYLE:
- <light or dark, colors, type, mood>
- <what must never appear>

CONTENT (use exactly this; don't add, cut or change facts):
<the real text>
```

Give files as downloads if you can, otherwise as separate code blocks. Then stop.
