# [Game title]

**Game Design Document**

| | |
|---|---|
| Working title | |
| Team | names and roles (design, code, art, audio, level) |
| Document version | 0.1 |
| Date | |
| Engine | Unity 6.7 LTS, Universal 2D |

> How to use this template: fill in section 1 first (the one-pager) and show it to your teacher before you build anything. Fill in the other sections before the second milestone. Keep it short: a table is better than a paragraph. Delete the hints in *italics* as you go. Update the change log whenever a decision changes.
>
> The template has three parts. Part I is the design: write it in the player's words ("jumps about three tiles high"), not in engine values. Part II is the look and the sound. Part III is how the game gets built and released. Exact numbers go to the tuning sheet at the end, because they change after every playtest and the design should not.

**Change log**

| Version | Date | Change |
|---|---|---|
| 0.1 | | First draft |

---

## Part I: Game design

## 1. One-pager

| | |
|---|---|
| **High concept** | *One sentence: who is the player, what do they do, why is it fun?* |
| **Genre** | |
| **Platform** | *Windows, Web* |
| **Target audience** | *Who is it for? How long is one session?* |
| **Camera and view** | |
| **Input** | |
| **Scope** | *How many levels, enemies, abilities? Be honest.* |
| **Comparable games** | *2–3 games and what you take from each* |

**Design pillars**

*Three short principles. Every later decision should fit at least one of them.*

1.
2.
3.

**Core loop**

*What does the player do again and again? Draw it as 3–5 steps in a circle.*

**What makes it different**

*1–3 points.*

---

## 2. Game overview

### 2.1 Setting and story

*5 sentences at most. How is the story told (text, environment, nothing)?*

### 2.2 Objectives

| Level of goal | Objective |
|---|---|
| Game | |
| Level | |
| Moment to moment | |

### 2.3 Win and lose conditions

### 2.4 Game flow

*Which screens exist and how does the player get from one to another? Draw boxes and arrows.*

---

## 3. Player

### 3.1 Movement

*How should moving feel? Describe it so that someone who has not seen the game can imagine it: how fast is the hero compared to the screen, how high and how far does it jump (in tiles), what makes it forgiving?*

### 3.2 Health and resources

| Resource | Size | How it is gained | How it is spent |
|---|---|---|---|

*Size in the player's terms: how many hits, how many uses.*

### 3.3 Abilities

| Ability | Input | Paid with | Rhythm | Effect |
|---|---|---|---|---|

*For each ability: when should the player choose this one and not another?*

### 3.4 Items and inventory

| Item | Type | Effect |
|---|---|---|

---

## 4. Enemies

| Enemy | Toughness | Behaviour |
|---|---|---|

*Describe each behaviour as states and the conditions that switch between them.*

## 5. Hazards and level elements

| Element | Effect |
|---|---|

## 6. Level design

### 6.1 Metrics

*How high and how far can the player jump? What follows for gaps and steps? Give these in tiles: they are design rules for whoever builds the levels.*

### 6.2 Levels

*For each level: its purpose, a rough sketch, and a list of beats (what happens in what order, what the player learns).*

## 7. Controls

| Action | Keyboard and mouse | Gamepad |
|---|---|---|

## 8. Camera

## 9. User interface

*Sketch the HUD. List the screens (menu, pause, game over…) and what is on each.*

## Part II: Art and audio direction

*In a larger project this part is a separate document, the art bible, with its own owner, and the GDD only links to it. Write it so that an artist could work from it without reading Part I.*

## 10. Art direction

*Style, mood, palette (5–10 colours with their roles), resolution and scale (camera size, pixels per unit). Add 2–3 reference pictures and at least one mockup: your real sprites placed together at their real size. Who makes what?*

## 11. Audio

*Music and the list of sound effects. Where do they come from?*

## Part III: Production

## 12. Technical overview

*Engine version, packages, scenes, layers, folder structure, naming rules, how you use Git.*

## 13. Production

### 13.1 Scope

| Tier | Content |
|---|---|
| Minimum (must ship) | |
| Target | |
| Stretch | |
| Not in this game (parked ideas) | |

### 13.2 Milestones

| Milestone | Deliverable | Date | Owner |
|---|---|---|---|

### 13.3 Risks

| Risk | Impact | Response |
|---|---|---|

### 13.4 Playtest questions

*3–4 questions you want answered by watching someone else play.*

### 13.5 Playtest results

*One line per remark. Measure before you decide: the player is right about what happened, the solution is your job. Update the design sections too, and note the version in the change log.*

| What the player said | What we found | What we decided |
|---|---|---|
| | | |

## 14. Asset list

*Everything you did not make yourselves: what, who made it, where it comes from, which licence.*

| Use | Asset | Author | Source | Licence |
|---|---|---|---|---|

## 15. Market and release

*Even a free student game is made for someone. Answer briefly; for a competition entry or a portfolio piece this section decides what the jury or the visitor sees first.*

| | |
|---|---|
| Audience | *Who is it for (age, what else do they play)? Is the content suitable for them?* |
| Positioning | *One sentence for the game page. What must the first screenshot show?* |
| Price and licence | *Free? May others reuse it?* |
| Where it is published | *Game page (for example itch.io), repository release, competition upload* |
| What you show and when | *Per milestone: a clip, screenshots, a playable demo, a trailer* |
| Why play again | *Score or time, secrets, a second character, updates* |
| How you find out | *Playtests, a feedback form, comments* |

## Appendix A: Tuning sheet

*The exact starting values behind Part I. Expect to change them often; note the date when you do.*

| Section | Parameter | Value | Note |
|---|---|---|---|
| 3.1 Movement | Run speed | | |
| 3.1 Movement | Jump height | | |
| 3.2 Resources | Health | | |
| 3.3 Abilities | | | |
| 4 Enemies | | | |
