# STORY BIBLE — Celebi & The Johto Shift

This is the canon for all Johto map writing in this project. All new or edited town, route, interior, sign, NPC, and event dialogue must follow it.

## 1. Core Plot

A rogue splinter cell of Team Rocket tampered with Celebi at the Ilex Forest shrine using salvaged Silph/Radio equipment. They tried to rewind the timeline before their defeat in Kanto.

The experiment failed. Celebi's panicked time-warp pulse fractured Johto's geography. Johto's routes and towns bent overnight into an older, rawer layer of Johto. Familiar roads now end in wrong places. Old shrines, wild Pokémon, and old paths overlap with the present day.

The player cannot undo the shift by winning one battle. The immediate work is to find the Rocket remnants, understand the wired shrine equipment, and calm Celebi before the bleed gets worse.

## 2. Roster Constraint

Do NOT add or mention Space World '97 dex Pokémon that are not in the ROM.

Keep all encounters, trainer rosters, Pokémon mentions, and dialogue grounded in species that already exist in this ROM. Check `constants/pokemon_constants.asm` and `data/pokemon/base_stats/` before naming a species.

Celebi is the story catalyst. Do not replace it with a new species. Do not invent a new legendary Pokémon. Do not mention cut or unreleased Space World species in signs, rumors, or battle text.

## 3. Setting Rules

- The shift is an older, rawer layer of Johto pushing through. It is not a distant continent and not a dream.
- The shift happened overnight and is still active. Geography, weather, radio signals, and wild encounters are unstable.
- Johto towns and routes remain recognizable, but their edges bend into older Johto terrain and roads.
- Ilex Forest shrine is the center of the incident. Team Rocket wired radio hardware into it.
- Goldenrod Radio Tower and salvaged Silph technology are tied to the interference.
- Ecruteak's Tin Tower and the GS Ball resonate with Celebi. That resonance can calm Celebi if the shrine hardware is shut down.
- Kurt and the Ecruteak sages know practical shrine work. They do not lecture in vague mysticism. They name the hardware, the risk, and the next step.
- HAROLD is silent. He crossed over from Kanto right as the distortion hit. NPCs may treat him as an outsider. Never call him Red, Gold, or Ethan in game. His default player name is HAROLD; original alternatives are CALVIN, MARCUS, DEVON, TREVOR, and GRANT.
- Silver is the Johto rival. Use she/her pronouns. She is blunt, impatient, and unsentimental. She is trapped in the Johto shift while hunting the Rocket remnants, and she is furious about their mess.
- VANCE is the Kanto rival and Oak's grandson. His default rival name is VANCE; original alternatives are DAMON, BLAIR, GRANT, SPIKE, and TROY. He is a mean-spirited bully and sore loser who treats Pokémon as tools. Keep his rants E-rated: no profanity and no slurs.
- Prof. Oak stammers, sighs, and apologizes when VANCE is present or mentioned.
- Prof. Elm is frazzled and fast-talking. He tracks temporal distortion waves and scrambled radio frequencies from his lab.
- Rocket executives are cold, arrogant ex-Silph scientists. Their time-rewind experiment spiraled out of control. They blame the equipment, the field, or Celebi before they blame themselves.

## 4. Character Voices

### HAROLD (Kanto Protagonist)
Silent. His dialogue is only `...` when a text label needs his voice. Other characters describe him as the quiet outsider from Kanto who arrived as the pulse hit. Never call him Red, Gold, or Ethan in game. Use the Space World '97 Gold sprites for his walking sprite, front sprite, and back sprite. Keep the original Gen I bicycle sprites.

### VANCE (Kanto Rival — Oak's Grandson)
A mean-spirited bully and sore loser. He brags, mocks HAROLD, and treats Pokémon as tools. His rants stay E-rated: no profanity and no slurs. Oak is visibly uncomfortable around him.

### Prof. Oak (Kanto)
Kind but flustered. He stammers, sighs, and apologizes whenever VANCE is present or mentioned, especially at the intro name prompt, starter selection, Pokédex handoff, and Indigo Plateau.

### SILVER (Rival — She/Her)
Blunt, impatient, unsentimental. Short sentences. She does not comfort or praise. She hunts Rocket remnants because they ruined the region and trapped her in the Johto shift. She gives facts and warnings, not speeches.

### Prof. Elm
Frazzled, fast-talking researcher. He interrupts himself, corrects a reading, and jumps to the next measurement. He talks about temporal distortion waves, radio frequency drift, and scrambled signals from the lab.

### Kurt & Ecruteak Sages
Gruff, practical shrine keepers. They speak plainly about Ilex Forest, wired radio hardware, GS Ball resonance, Tin Tower, and how to calm Celebi. They give concrete tasks and warnings.

### Rocket Executives
Cold, arrogant ex-Silph scientists. They talk about the rewind field, calibration, and recovered Silph/Radio parts. They refuse to accept blame. The experiment spiraled, and they still call it a control problem.

## 5. Dialogue Rules (Anti-Slop)

Ban all generic RPG filler and AI clichés. In particular, never use these words or phrases:

- "bustling"
- "vibrant"
- "whispers of"
- "testament to"
- "adventure awaits"
- "legends say"
- "welcome to [town]"
- "young traveler"

Also avoid empty lines such as "Nice town, huh?", "What a day!", or "Good luck!" with no concrete detail.

Every town/route NPC must say one of these three things:

1. A concrete reaction to the sudden Johto geography shift.
2. A rumor about Team Rocket near Ilex Forest, Goldenrod, or Ecruteak.
3. A practical gameplay tip tied to the current map or situation.

Signs and event text must also be concrete. A sign can name the route, note the Johto shift, warn about a blocked path, or mention a Rocket sighting. Do not fill a sign with generic town praise.

Key story conversations use multiple `para` paragraphs so the text scrolls instead of being cut off. Do not truncate story text to fit one box.

## 6. Text Formatting Standard

Use pokered's text macros only: `text`, `line`, `cont`, and `para`. End with `done` or `prompt`.

- Wrap every displayed line strictly at 18 characters per line or fewer.
- Use `line` for the second line of a paragraph and each later line in that paragraph.
- Use `cont` for a continuation line when the sentence continues without a new paragraph.
- Use `para` to start a new scrolled paragraph, especially for Elm, Silver, Kurt, the sages, and Rocket executives.
- Do not use `next` or raw binary text.
- Count characters exactly as displayed. `POKéMON` counts as 7 characters. Spaces count.

Example:

```asm
_ExampleText::
	text "ELM's readings"
	line "jump every time"
	cont "the road bends."
	para "The pulse came"
	line "from ILEX SHRINE."
	cont "Rocket wired it."
	done
```

## 7. Map Text Rules

- Preserve existing text labels and script pointers where possible. If several NPCs share one label, split them into separate labels so each speaker gives a fitting line.
- Do not add non-ROM species. Keep existing valid species names such as PIDGEY, RATTATA, HOOTHOOT, SNUBBULL, SPINARAK, MARILL, HOUNDOUR, CHIKORITA, CYNDAQUIL, SUNKERN, SUNFLORA, BELLSPROUT, SLOWPOKE, MAGIKARP, POLIWAG, CATERPIE, and CELEBI.
- Do not change battle rosters or encounter tables while writing dialogue.
- Keep HAROLD silent (never Red, Gold, or Ethan), VANCE a mean E-rated bully, and Silver she/her in every reference.
- Every sign and NPC in Johto maps must obey this bible after any edit.

## 8. Rewrite Checklist

Before finishing a Johto text change:

1. Every line of displayed text is 18 characters or fewer.
2. All dialogue uses `text`, `line`, `cont`, `para`, then `done` or `prompt`.
3. Key story talks use multiple `para` paragraphs.
4. No banned phrase or generic filler appears.
5. Every town/route NPC gives a shift reaction, Rocket rumor, or practical tip.
6. No unreleased Space World '97 dex species is named.
7. HAROLD stays silent (never Red, Gold, or Ethan); VANCE is a mean E-rated bully; Silver is she/her; Elm is frazzled and technical; Kurt and the sages are practical; Rocket executives are cold ex-Silph scientists.
8. The project compiles cleanly.
