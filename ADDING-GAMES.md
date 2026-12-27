# Adding a game to the LKT Launcher

Instructions for an AI assistant. Follow them from top to bottom. People can use them too.

**Result:** a folder with a Windows program and a `lkt.json`, packed as a `.zip`. The launcher does the rest:
every PC at the party finds the game, downloads it from the other PCs and keeps it up to date.
You never have to change the launcher's code to add a game.

## Rules

1. Only add games the group may share: their own, or free ones whose licence allows passing them on. Ask if you are not sure. Keep licence files in the folder.
2. The game must run on a Windows PC that has nothing installed: no Godot, Unity, Node, Python or SDK.
3. The game must work without internet. The party has almost none.
4. Do not upload, release or publish anything until the person tells you to. Everything in the folder goes to everyone, so look for passwords, keys, saves and logs first.
5. Do not change the game's own source without asking. Export it to a new folder.

## 1. Get a folder that runs by itself

The folder needs one `.exe`, `.bat` or `.cmd` that starts the game, and everything the game reads.

| Made with | How |
| --- | --- |
| Godot | Install the export templates of the same version, add a "Windows Desktop" preset, then run `godot --headless --path <project> --export-release "Windows Desktop" <new folder>\Game.exe`. Keep every file it writes. A C# game also gets a `data_...` folder, which must stay next to the `.exe`. |
| .NET | `dotnet publish -c Release -r win-x64 --self-contained -o <new folder>` |
| Unity, Unreal | A normal Windows build. Leave out the `..._DoNotShip` and `..._BackUpThisFolder` folders. |
| Web page | Pack it in a program that opens it by itself. A link to a web page does not work. |
| Old game or open source port | Unpack it to a folder. If it only has an installer, install it and copy the folder. Check that it does not depend on the registry. |

A `play.cmd` that starts an editor or a developer tool is **not** enough: friends do not have those tools.

Players' saves belong in their user folder (`%APPDATA%`; `user://` in Godot). A save in the game folder survives updates only if the new version does not contain the same file.

## 2. Write lkt.json

Put it in the folder's top level. Only `exe` is really required, and only if there is more than one `.exe` at the top.

```json
{
  "name": "Iron Squall: Red Front",
  "exe": "IronSquall.exe",
  "priority": 1,
  "summary": "A bullet hell shooter. Fly over the Baltic and bring down the Albatross.",
  "text": "What the game is about.\n\n# Controls\n- Arrows to fly\n- Space to shoot",
  "players": "1 or 2, on one screen",
  "tags": ["Shooter", "Bullet hell"],
  "screenshots": ["shot-1.jpg", "shot-2.jpg"],
  "needs": ["Visual C++ 2015-2022 (x64)"]
}
```

| Field | Meaning |
| --- | --- |
| `name` | Shown everywhere. Two games cannot have the same name. |
| `exe` | The program to start, relative to this file, for example `bin/game.exe`. |
| `args` | Arguments for every start. `{name}` becomes the player's nickname. |
| `workDir` | Working directory. Leave it out for the program's own folder, `"."` for the game folder. |
| `priority` | Place in the download order. 1 is first. Without it: after all games that have one. |
| `summary` | One or two sentences, up to 300 characters. |
| `text` | The page. `#` starts a heading, `-` a list item. Up to 12,000 characters. |
| `by`, `players`, `tags` | Who made it, how many can play, up to 8 kinds. |
| `cover` | A `.jpg` (not `.png`), upright (2:3), up to 4 MB. Leave it out and the launcher paints one that suits the name. |
| `screenshots` | Up to 10 `.jpg` files, up to 4 MB each. Real pictures of this game. |
| `exclude` | Files that are never shared, for example `["saves", "*.log"]`. |
| `needs` | What Windows must have. See below. |
| `port`, `hostArgs`, `joinArgs` | Playing together. See below. |

Write what is true: read the game's README and code, and do not invent features. Write in the language the group's other pages use.

### The player's nickname

Everyone should start with the same good settings, and with their own nickname already filled in. Put a default configuration in the folder.
If the game takes the name on its command line, use `{name}` in `args`, for example `+set name {name}`.
The launcher cannot write the nickname into a configuration file yet. The group wants this: remind them when a game needs it.

### needs

Best is a game that needs nothing (`--self-contained` for .NET). Otherwise use these names, or a part that fits only one:

`.NET 10 Desktop Runtime (x64)`, `.NET 9 Desktop Runtime (x64)`, `.NET 8 Desktop Runtime (x64)`, `Visual C++ 2015-2022 (x64)`, `Visual C++ 2015-2022 (x86)`, `DirectX 9 (June 2010)`

The server gets them from Microsoft once, and friends get them over the local network.

### Playing together

If the game can join a match from its command line, friends can join with one click:

```json
"port": 27960,
"hostArgs": "+set dedicated 0 +map q3dm17",
"joinArgs": "+connect {host}:{port}"
```

`{host}` is the address of the friend's PC and `{port}` is `port`. For your own games, add such an argument if the person agrees. If a game cannot do this, set only `port`: the button then copies the address.

## 3. Test it

1. Start the `.exe` from the folder. It must reach the menu and run a match without errors.
2. Copy the folder somewhere else, with a space in the path, and start it again. Many games break here.
3. Say honestly what you could not test, such as a PC without developer tools or a match between two PCs.

## 4. Pack it

The script [pack-game.ps1](pack-game.ps1) is next to this guide.

```powershell
powershell -ExecutionPolicy Bypass -File pack-game.ps1 -Folder "C:\path\to\folder" -Version 0.1
```

This checks `lkt.json` and the files, and writes `<name>-v0.1.zip` next to the folder. Fix everything it reports.

## 5. Release it

Every game has a **public GitHub repository of its own**. The launcher takes the `.zip` from its releases. Put the file there, not in the git history. The source code can stay in a private repository.

Ask before you upload. Then:

```powershell
gh release create v0.1 "iron-squall-red-front-v0.1.zip" --repo <owner>/<repository> --title "Iron Squall 0.1" --notes "First version"
```

- **One repository is one game, and one release has one `.zip`.** With two, the launcher does not know which one is the game and takes neither.
- A file can be 2 GB at most. Drafts and pre-releases are ignored.

### The first time: ask to be accepted

The person proposes one line in [games.txt](https://github.com/cyril-blanco/lkt-launcher/edit/main/games.txt) with the address of the repository, as a pull request. The owner of the launcher accepts it. After that the game shows up when an admin presses *Check for new games*, or within half an hour.

## New versions

Make a new release in the same repository, with a higher version number. Nobody has to accept it again.
Everyone gets it by themselves, and only the parts that changed are copied. A game that is running is updated after it is closed.
Do not rename files without need, because renamed files count as new.

## Before you say it is done

- [ ] The game starts from a copied folder, without developer tools.
- [ ] `lkt.json` has a name, a summary and real screenshots, and everything in it is true.
- [ ] There are no secrets, saves or logs in the folder, and the licence allows sharing.
- [ ] `pack-game.ps1` reports no problems.
- [ ] You told the person what you tested, what you did not, and how large the game is.
