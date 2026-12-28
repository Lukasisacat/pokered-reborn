import pathlib, re

crys = pathlib.Path("../pokegold-master/audio/music")
dest = pathlib.Path("crysaudio/music")
audio = pathlib.Path("audio.asm")
ptrs = pathlib.Path("crysaudio/music_pointers_red.asm")

# Gen 2 files to copy (filename, original label inside file)
files_to_copy = [
    ("pallettown.asm", "Music_PalletTown"),
    ("newbarktown.asm", "Music_NewBarkTown"),
    ("viridiancity.asm", "Music_ViridianCity"),
    ("celadoncity.asm", "Music_CeladonCity"),
    ("vermilioncity.asm", "Music_VermilionCity"),
    ("lavendertown.asm", "Music_LavenderTown"),
    ("route1.asm", "Music_Route1"),
    ("route3.asm", "Music_Route3"),
    ("route12.asm", "Music_Route12"),
    ("indigoplateau.asm", "Music_IndigoPlateau"),
    ("kantogymbattle.asm", "Music_KantoGymBattle"),
    ("kantotrainerbattle.asm", "Music_KantoTrainerBattle"),
    ("kantowildbattle.asm", "Music_KantoWildBattle"),
    ("pokemoncenter.asm", "Music_PokemonCenter"),
    ("pokemontower.asm", "Music_PokemonTower"),
    ("gym.asm", "Music_Gym"),
    ("profoak.asm", "Music_ProfOak"),
    ("profoakspokemontalk.asm", "Music_ProfOaksPokemonTalk"),
    ("bicycle.asm", "Music_Bicycle"),
    ("surf.asm", "Music_Surf"),
    ("gamecorner.asm", "Music_GameCorner"),
    ("mtmoonsquare.asm", "Music_MtMoonSquare"),
    ("halloffame.asm", "Music_HallOfFame"),
    ("credits.asm", "Music_Credits"),
]

copied_labels = set()
a_txt = audio.read_text(encoding="utf-8")
inc = []

for fname, g2_lbl in files_to_copy:
    src = crys / fname
    if not src.exists():
        continue

    song_text = src.read_text(encoding="utf-8")
    safe_lbl = f"GSC_{g2_lbl}"
    # Rename all occurrences of the main song label & sub-labels starting with g2_lbl
    song_text = re.sub(rf"\b{g2_lbl}", safe_lbl, song_text)

    out_file = dest / f"gsc_{fname}"
    out_file.write_text(song_text, encoding="utf-8")
    copied_labels.add(safe_lbl)

    inc_line = f'SECTION "GSC {fname}", ROMX\nINCLUDE "crysaudio/music/gsc_{fname}"'
    if inc_line not in a_txt:
        inc.append(inc_line)

# Choose Pallet Town target based on what actually exists in pokegold-master
pallet_target = (
    "GSC_Music_PalletTown"
    if "GSC_Music_PalletTown" in copied_labels
    else ("GSC_Music_NewBarkTown" if "GSC_Music_NewBarkTown" in copied_labels else "Music_PalletTown")
)

pointer_map = {
    "Music_PalletTown": pallet_target,
    "Music_Cities1": "GSC_Music_ViridianCity",
    "Music_Cities2": "GSC_Music_Route3",        # Cerulean City uses Route 3 in Gen 2
    "Music_Celadon": "GSC_Music_CeladonCity",
    "Music_Cinnabar": "GSC_Music_Route1",       # Cinnabar Island uses Route 1 in Gen 2
    "Music_Vermilion": "GSC_Music_VermilionCity",
    "Music_Lavender": "GSC_Music_LavenderTown",
    "Music_Routes1": "GSC_Music_Route1",
    "Music_Routes3": "GSC_Music_Route3",
    "Music_Routes4": "GSC_Music_Route12",
    "Music_IndigoPlateau": "GSC_Music_IndigoPlateau",
    "Music_GymLeaderBattle": "GSC_Music_KantoGymBattle",
    "Music_TrainerBattle": "GSC_Music_KantoTrainerBattle",
    "Music_WildBattle": "GSC_Music_KantoWildBattle",
    "Music_PokemonCenter": "GSC_Music_PokemonCenter",
    "Music_PokemonTower": "GSC_Music_PokemonTower",
    "Music_Gym": "GSC_Music_Gym",
    "Music_MeetProfOak": "GSC_Music_ProfOak",
    "Music_OaksLab": "GSC_Music_ProfOaksPokemonTalk",
    "Music_BikeRiding": "GSC_Music_Bicycle",
    "Music_Surfing": "GSC_Music_Surf",
    "Music_GameCorner": "GSC_Music_GameCorner",
    "Music_Dungeon2": "GSC_Music_MtMoonSquare",
    "Music_HallOfFame": "GSC_Music_HallOfFame",
    "Music_Credits": "GSC_Music_Credits",
}

p_txt = ptrs.read_text(encoding="utf-8")
for g1_lbl, g2_target in pointer_map.items():
    if g2_target in copied_labels:
        p_txt = re.sub(rf"\bdba\s+{g1_lbl}\b", f"dba {g2_target}", p_txt)

if inc:
    audio.write_text(a_txt.rstrip() + "\n\n" + "\n\n".join(inc) + "\n", encoding="utf-8")
ptrs.write_text(p_txt, encoding="utf-8")
print(f"Done! Copied {len(copied_labels)} Gen 2 tracks and updated pointers.")

