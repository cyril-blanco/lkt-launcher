<img src="logo.svg" alt="LKT" width="300">

# LKT Launcher

Le launcher des LAN de LANekdote. Un tout petit programme à télécharger, et tous les jeux arrivent par le réseau local, directement depuis les PC des autres.

### [Télécharger LKT.exe](../../releases/download/launcher/LKT.exe) (59 Ko, Windows 10 et 11)

## À la LAN

1. Branche ton PC au réseau et lance `LKT.exe`. Il trouve la LAN tout seul.
2. Écris ton pseudo et clique sur **Join**. Si Windows pose une question sur le pare-feu, réponds **Oui**.

C'est tout. Les jeux s'installent les uns après les autres et se mettent à jour tout seuls.

- **À la maison,** `LKT.exe` attend la LAN et ne fait rien d'autre. Tu peux le télécharger à l'avance.
- **« Windows a protégé votre ordinateur » :** le programme n'est pas signé. Clique sur *Informations complémentaires*, puis *Exécuter quand même*.
- **Rien ne se passe ?** Demande à un admin l'adresse du serveur et écris-la dans la case.

## Pour les admins

1. Mets [LKT-Server.exe](../../releases/download/launcher/LKT-Server.exe) et [LKT-Launcher.exe](../../releases/download/launcher/LKT-Launcher.exe) dans un même dossier, sur un PC qui reste allumé.
2. Lance `LKT-Server.exe`. Sa fenêtre affiche le code admin.
3. Dans ton launcher, ouvre *Settings*, écris le code, puis l'adresse de cette page comme *GitHub repository*.

Le serveur prend ici les nouveaux jeux et les nouvelles versions, une seule fois pour tout le monde. Pour chercher tout de suite : **Check for new games**.

Fais-le une fois à la maison, avec une bonne connexion. Ensuite, la LAN n'a presque plus besoin d'internet.

## Les jeux

Chaque jeu est un `.zip` prêt à jouer dans les [releases](../../releases). Pas besoin de les télécharger à la main.

[Licences](LICENCES.txt)
