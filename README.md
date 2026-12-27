<img src="logo.svg" alt="LKT" width="300">

# LKT Launcher

Le launcher des LAN de LANekdote. Un tout petit programme à télécharger, et tous les jeux arrivent par le réseau local, directement depuis les PC des autres.

### [Télécharger LKT.exe](../../releases/download/launcher/LKT.exe) (65 Ko, Windows 10 et 11)

## À la LAN

1. Branche ton PC au réseau et lance `LKT.exe`. Il trouve la LAN tout seul.
2. Écris ton pseudo et clique sur **Join**. Si Windows pose une question sur le pare-feu, réponds **Oui**.

C'est tout. Les jeux s'installent les uns après les autres et se mettent à jour tout seuls.

- **« Windows a protégé votre ordinateur » :** le programme n'est pas signé. Clique sur *Informations complémentaires*, puis *Exécuter quand même*.
- **Rien ne se passe ?** Demande à un admin l'adresse du serveur et écris-la dans la case.

## À la maison

Pas de LAN autour de toi ? Lance `LKT.exe`, attends quelques secondes et clique sur **Not at the party? Get it from the internet**. Écris ton pseudo, puis clique sur **Get the games from the internet**. Les jeux s'installent tout seuls.

Quand tu arrives à la LAN, clique sur **Join** en haut. Tes jeux restent installés.

## Pour les admins

1. Mets [LKT-Server.exe](../../releases/download/launcher/LKT-Server.exe) et [LKT-Launcher.exe](../../releases/download/launcher/LKT-Launcher.exe) dans un même dossier, sur un PC qui reste allumé.
2. Lance `LKT-Server.exe`. Sa fenêtre affiche le code admin.
3. Dans ton launcher, ouvre *Settings* et écris le code.

Le serveur prend ici les nouveaux jeux et les nouvelles versions, une seule fois pour tout le monde. Pour chercher tout de suite : **Check for new games**.

Fais-le une fois à la maison, avec une bonne connexion. Ensuite, la LAN n'a presque plus besoin d'internet.

## Ajouter ton jeu

1. Crée un dépôt **public** sur GitHub pour ton jeu. Le code peut rester ailleurs.
2. Prépare le `.zip` avec le [guide](ADDING-GAMES.md). Il est écrit pour les IA : donne-le à la tienne.
3. Dans ton dépôt, crée une *release* et mets le `.zip` dedans. Un seul `.zip` par release.
4. Ouvre [la liste des jeux](https://github.com/cyril-blanco/lkt-launcher/edit/main/games.txt), ajoute une ligne avec l'adresse de ton dépôt et clique sur *Commit changes*, *Propose changes*, puis *Create pull request*.

Dès que ta demande est acceptée, tout le monde reçoit ton jeu.

**Pour le mettre à jour,** publie une nouvelle release dans ton dépôt. Tu n'as rien à demander : le launcher la trouve en une demi-heure au plus.

### Accepter un jeu

GitHub prévient le propriétaire de cette page. Il ouvre la demande, regarde le dépôt, puis clique sur *Merge pull request*. Accepter un jeu, c'est aussi accepter ses futures versions. Pour arrêter les mises à jour d'un jeu, il suffit d'effacer sa ligne.

[Licences](LICENCES.txt)
