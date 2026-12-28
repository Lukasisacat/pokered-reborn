# pokered-reborn — Johto/Nihon build

pokered-reborn is a fork of pokered-crysaudio, a disassembly of Pokémon Red and Blue with the Pokémon Crystal sound engine by Sanqui and dannye. This fork adds storyline and Johto/Nihon maps, events, text, GBC color support, and a Field Debug Menu.

It builds these ROMs:

- `pokered.gbc` — Pokémon Red
- `pokeblue.gbc` — Pokémon Blue
- `pokeblue_debug.gbc` — Pokémon Blue debug build with the Field Debug Menu

Because this fork changes the game, its ROM checksums do not match the upstream Pokémon Red/Blue or pokered-crysaudio releases.

To set up the repository, see [**INSTALL.md**](INSTALL.md). Run `make` from the repository root to build all three ROMs.

## Credits

- Pokémon Red/Blue disassembly: pret contributors
- Pokémon Crystal sound engine port: Sanqui and dannye
- Johto/Nihon fork: see the repository history

## See also

- [**Wiki**][wiki] (includes [tutorials][tutorials])
- [**Symbols**][symbols]
- [**Tools**][tools]

You can find us on [Discord (pret, #pokered)](https://discord.gg/d5dubZ3).

For other pret projects, see [pret.github.io](https://pret.github.io/).

[wiki]: https://github.com/pret/pokered/wiki
[tutorials]: https://github.com/pret/pokered/wiki/Tutorials
[symbols]: https://github.com/pret/pokered/tree/symbols
[tools]: https://github.com/pret/gb-asm-tools
