# Project Rules

## Johto/Nihon Writing

All future Johto/Nihon map writing MUST follow `STORY_BIBLE.md`.

This rule covers every town, route, interior, gate, sign, NPC, trainer, and event text in the Johto/Nihon maps, including `text/Johto.asm`, `scripts/Johto*.asm`, and any new Johto/Nihon text files.

Required checks for every Johto/Nihon text change:

- Keep the plot canon: Celebi at the Ilex Forest shrine, sabotaged with salvaged Silph/Radio equipment by a rogue Team Rocket splinter cell; the failed time rewind made Johto bleed into Nihon.
- Never mention Space World '97 dex Pokémon that are not in the ROM. Use only species already present in `constants/pokemon_constants.asm` and `data/pokemon/base_stats/`.
- Follow the character voices in `STORY_BIBLE.md`: Red is silent (`...`); Silver is she/her, blunt, impatient, and hunting Rocket remnants; Prof. Elm is frazzled and tracks distortion waves and scrambled radio frequencies; Kurt and the Ecruteak sages speak plainly about Ilex hardware, the GS Ball, and Tin Tower resonance; Rocket executives are cold ex-Silph scientists.
- Follow the anti-slop rules in `STORY_BIBLE.md`, including every banned phrase.
- Every town/route NPC must give a concrete Nihon-shift reaction, a Rocket rumor near Ilex Forest/Goldenrod/Ecruteak, or a practical gameplay tip.
- Format dialogue with `text`, `line`, `cont`, and `para`; wrap every line at 18 characters or fewer; use multiple `para` paragraphs for key story talks; end with `done` or `prompt`.
- Do not add or mention non-ROM Species. Do not change encounter tables or trainer rosters during text-only rewrites.
- Rebuild with `make` from the repository root (this builds `pokered.gbc`, `pokeblue.gbc`, and `pokeblue_debug.gbc`; see `INSTALL.md` for RGBDS 1.0.1 setup) and confirm the build passes before finishing.

## Git

Commit every change after the required checks pass. Do not leave completed work uncommitted. Keep each commit focused on one change.
