# Project Rules

## Writing (Johto and Kanto)

All future map writing MUST follow `STORY_BIBLE.md`.

This rule covers every town, route, interior, gate, sign, NPC, trainer, and event text in the Johto maps and Kanto maps, including `text/Johto.asm`, `scripts/Johto*.asm`, Kanto text files, and any new text files.

Required checks for every Johto text change:

- Keep the plot canon: Celebi at the Ilex Forest shrine, sabotaged with salvaged Silph/Radio equipment by a rogue Team Rocket splinter cell; the failed time rewind fractured Johto's geography.
- Never mention Space World '97 dex Pokémon that are not in the ROM. Use only species already present in `constants/pokemon_constants.asm` and `data/pokemon/base_stats/`.
- Follow the character voices in `STORY_BIBLE.md`: HAROLD is silent (`...`) and is never called Red, Gold, or Ethan in game; VANCE is the Kanto rival and Oak's grandson, a mean-spirited bully and sore loser with E-rated rants; Oak stammers, sighs, and apologizes when VANCE is present or mentioned; Silver is she/her, blunt, impatient, and hunting Rocket remnants; Prof. Elm is frazzled and tracks distortion waves and scrambled radio frequencies; Kurt and the Ecruteak sages speak plainly about Ilex hardware, the GS Ball, and Tin Tower resonance; Rocket executives are cold ex-Silph scientists.
- Default player name is HAROLD and default rival name is VANCE. Do not put RED, ASH, JACK, BLUE, GARY, or JOHN in the preset name lists. Use Space World '97 character sprites and unused Space World trainer sprites for original Kanto NPCs and trainers. Keep the original Gen I bicycle sprites.
- Follow the anti-slop rules in `STORY_BIBLE.md`, including every banned phrase.
- Every town/route NPC must give a concrete Johto-shift reaction, a Rocket rumor near Ilex Forest/Goldenrod/Ecruteak, or a practical gameplay tip. Kanto NPCs must give a concrete shift reaction, Rocket rumor, or practical tip tied to the story bible.
- Format dialogue with `text`, `line`, `cont`, and `para`; wrap every line at 18 characters or fewer; use multiple `para` paragraphs for key story talks; end with `done` or `prompt`.
- Do not add or mention non-ROM Species. Do not change encounter tables or trainer rosters during text-only rewrites.
- Do not insert or reorder WRAM bytes in `ram/wram.asm`; save offsets must stay stable.
- Rebuild with `make` from the repository root (this builds `pokered.gbc`, `pokeblue.gbc`, and `pokeblue_debug.gbc`; see `INSTALL.md` for RGBDS 1.0.1 setup) and confirm the build passes before finishing.

## Git

Commit every change after the required checks pass. Do not leave completed work uncommitted. Keep each commit focused on one change.
