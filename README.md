<img src="logo.svg" alt="LKT" width="300">

# LKT Launcher

**English** · [Français](README.fr.md)

The launcher for LANekdote's LAN parties. You download one tiny program, and all games come over the local network, straight from the other PCs.

### [Download LKT.exe](../../releases/download/launcher/LKT.exe) (59 KB, Windows 10 and 11)

## At the party

1. Connect your PC to the network and start `LKT.exe`. It finds the party by itself.
2. Type your nickname and press **Join**. If Windows asks about the firewall, press **Yes**.

That is all. The games install one after the other and update themselves.

- **Nothing comes from the internet.** `LKT.exe` copies everything from the PCs at the party. Without a party it waits, so you can download it beforehand.
- **"Windows protected your PC":** the program is not signed. Press *More info*, then *Run anyway*.
- **Nothing happens?** Ask Seb for the server's address and type it in the box.
- **Not there in person?** Join through a VPN that works like a local network. If the party does not show up, type the server's address on the VPN.

## For admins

1. Put [LKT-Server.exe](../../releases/download/launcher/LKT-Server.exe) and [LKT-Launcher.exe](../../releases/download/launcher/LKT-Launcher.exe) in one folder, on a PC that stays on.
2. Start `LKT-Server.exe`. Its window shows the admin code.
3. In your launcher, open *Settings* and type the code.

The server gets new games and new versions from here, once for everyone. To look right away, press **Check for new games**.

Do this once at home, on a good connection. After that the party hardly needs the internet.

## Add your game

1. Make a **public** GitHub repository for your game. The source code can stay somewhere else.
2. Prepare the `.zip` with the [guide](ADDING-GAMES.md). It is written for AIs, so give it to yours.
3. In your repository, make a release and put the `.zip` in it. Only one `.zip` per release.
4. Open [the list of games](https://github.com/cyril-blanco/lkt-launcher/edit/main/games.txt), add a line with the address of your repository, and press *Commit changes*, *Propose changes*, then *Create pull request*.

As soon as your request is accepted, everyone gets your game.

**To update it,** publish a new release in your repository. You do not have to ask again. The server finds it within half an hour.

### Accepting a game

GitHub tells the owner of this page about the request. Open it, look at the repository, then press *Merge pull request*. Accepting a game also accepts its later versions. To stop a game's updates, delete its line.

[Licences](LICENCES.txt)
