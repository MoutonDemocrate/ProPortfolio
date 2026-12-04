---
layout: post
title: Dying To Get In - Lux Nova Studio
description: Creative director on a narrative game, for my second year internship
image: assets/images/dying_to_get_in.png
---

# Three months as a creative director

{: style="text-align: justify" }
I did my second year internship at **Lux Nova Studio**, an independent game development studio, working on **Dying To Get In** — a narrative game about an undead Halloween party, where you play the bouncer deciding who gets in. It started life as a game jam entry and grew into a real project.

{: style="text-align: justify" }
My role covered more ground than the title suggests: **creative director**, **programmer**, **designer** and **artist**. I was responsible for the **technical architecture** of the project, for **organising the team**, for **managing the code** on GitHub, and for the **final creative decisions** — which is a polite way of saying I was the one who had to settle arguments.

## The technical side

{: style="text-align: justify" }
The game runs on **Godot 4.4** with the Compatibility renderer, using Nathan Hoad's **DialogueManager** addon for the writing. The interesting problem was the rules system: the player is handed a set of entry rules that change as the night goes on, and the dialogue has to be able to read and modify them. That pushed the architecture towards a small set of well-defined autoloads — one owning everything rule-adjacent, one for global state — so that writers could touch game logic from a dialogue file without the whole thing collapsing.

{: style="text-align: justify" }
The art is hand-drawn pixel art on a restricted 64-colour palette, with Blender used for some of the background and character passes.
