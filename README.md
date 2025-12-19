# CHD Conversion Scripts

Simple Bash scripts for batch‑converting game images to CHD using `chdman`.

- `bin-cue-to-chd.sh` – converts `.cue` (with associated `.bin` files) to `.chd`
- `iso-to-chd.sh` – converts `.iso` images to `.chd` (e.g. DVD‑style games)

Both scripts are generic and can be used for multiple systems, as long as the emulator supports CHD.

---

## Requirements

- `bash`
- `chdman` (part of the MAME tools / rom-tools package)
- Enough free disk space for temporary CHD creation

On Linux, `chdman` is usually provided by a package such as `mame-tools` or `rom-tools`.
On macOS, you can install via Homebrew (`brew install rom-tools`).
On Windows, download the MAME tools bundle and place `chdman.exe` somewhere in your `PATH`.

---

## Scripts

### `bin-cue-to-chd.sh`

Converts every `.cue` file it finds (recursively) into a `.chd`.

**Behavior:**

- Scan from the current directory downward for `*.cue`
- For each `.cue`, create `Name.chd` in the current (root) directory
- If `Name.chd` already exists, the script skips it instead of overwriting

**Usage:**

1. Place the script alongside your game folders
2. cd into the root folder that contains your game directories (extract from zips if needed)
`cd /path/to/games`
3. Make the script executable
`chmod +x bin-cue-to-chd.sh`
4. Run it
`./bin-cue-to-chd.sh`


This works well for systems that distribute games as BIN/CUE pairs (for example PS1 and some others).

---

### `iso-to-chd.sh`

Converts every `.iso` file it finds (recursively) into a `.chd`.

**Behavior:**

- Scan from the current directory downward for `*.iso`
- For each `.iso`, create `Name.chd` in the current (root) directory
- If `Name.chd` already exists, the script skips it instead of overwriting

The script is written to use `createdvd` for DVD‑style images, which is recommended for some emulators and systems.

**Usage:**

1. cd into the root folder that contains your game directories
`cd /path/to/games`
2. Make the script executable
`chmod +x iso-to-chd.sh`
3. Run it
`./iso-to-chd.sh`


If you are on newer MAME versions (0.263+), you may want to add `-hs 2048` inside the script to ensure the correct sector size for DVD images, as discussed in the references.

---

## Notes

- Always test a couple of converted games in your emulator before deleting the original images.
- For CD‑based games, keep the `.cue` files as your primary source; for DVD‑style games, keep the original `.iso` until you are sure the `.chd` works.
- CHD is a **lossless** format designed for emulation: conversions back and forth should not degrade data when done correctly.

---

## References

- Compressing Games to CHD – Ravener  
  <https://ravener.is-a.dev/posts/compressing-games-to-chd>

- The Ultimate ROM File Compression Guide (CHD section) – Retro Game Corps  
  <https://retrogamecorps.com/2023/02/06/the-ultimate-rom-file-compression-guide/#CHD>

- Dumping Your Own Games – PPSSPP Docs  
  <https://www.ppsspp.org/docs/getting-started/dumping-games/>

