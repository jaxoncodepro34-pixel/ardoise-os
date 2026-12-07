# Ardoise OS

Système d'exploitation Linux **léger, rapide, avec lancement facile des fichiers .exe**, pensé pour les PC modestes (4 Go de RAM, disque dur mécanique, processeur double cœur).

- **Base** : Debian 13 « trixie » (noyau 6.12)
- **Bureau** : Xfce 4.20, thème sombre Greybird + icônes Papirus
- **Navigateur** : Firefox ESR (uBlock Origin préinstallé, télémétrie coupée)
- **Fichiers .exe** : Wine 64 + 32 bits, winetricks, double-clic sur un .exe
- **Optimisations** : zram, earlyoom, TLP (batterie), ordonnanceur adapté au disque dur
- **Installateur** : Calamares (graphique)
- **Langue** : français (clavier AZERTY, fuseau Europe/Paris)
- **Format** : image ISO hybride, démarre sur clé USB en BIOS classique et en UEFI

> État du projet : la configuration a été écrite sans pouvoir lancer une vraie construction. La première construction peut demander un petit ajustement (voir « Dépannage »).

## 1. Mettre le projet sur GitHub

1. Crée un compte sur github.com, puis un nouveau dépôt nommé `ardoise-os` (public, sans fichier initial).
2. Envoie tout le contenu de ce dossier (y compris le dossier caché `.github`). Le plus simple : installe git et lance, dans le dossier :

```
git init
git add .
git commit -m "Ardoise OS 1.0"
git branch -M main
git remote add origin https://github.com/TON_PSEUDO/ardoise-os.git
git push -u origin main
```

(Si tu envoies les fichiers via le site web, pense à glisser aussi le dossier `.github`. Les permissions exécutables sont rétablies automatiquement par la construction.)

## 2. Construire l'ISO avec GitHub Actions (recommandé)

1. Sur GitHub : onglet **Actions** > **Construire Ardoise OS** > **Run workflow**.
2. Attends 30 à 90 minutes.
3. Télécharge l'ISO dans la section **Artifacts** du run (`ardoise-os-iso`).

Pour publier une version dans **Releases** : crée un tag `v1.0` (`git tag v1.0 && git push --tags`). GitHub limite un fichier de release à 2 Go ; si l'ISO dépasse, garde l'artefact ou retire LibreOffice de la liste de paquets.

## 3. Construire en local (optionnel)

Sur Debian, Ubuntu ou MX Linux, avec ~15 Go libres :

```
sudo ./build.sh
```

## 4. Tester sans rien installer (mode live)

1. Branche une clé USB de 8 Go minimum. **Elle sera entièrement effacée.**
2. Grave l'ISO avec **balenaEtcher**, **Rufus** (mode DD) ou, sous Linux :

```
sudo dd if=ardoise-os-1.0-amd64.iso of=/dev/sdX bs=4M status=progress conv=fsync
```

(remplace `/dev/sdX` par ta clé ; vérifie avec `lsblk`, une erreur peut effacer ton disque)

3. Redémarre, ouvre le menu de démarrage (souvent F12 sur Lenovo) et choisis la clé USB.
4. Le système démarre en mode live (session `ardoise`, sans mot de passe).

## 5. Garder tes fichiers sur la clé (persistance, optionnel)

Après avoir gravé la clé, crée une partition supplémentaire sur l'espace restant, formatée en ext4 avec le nom (label) `persistence`, puis écris dedans un fichier `persistence.conf` contenant une seule ligne : `/ union`. Au prochain démarrage, tes fichiers et réglages seront conservés.

## 6. Installer sur le disque

**Sauvegarde d'abord tes données** sur un disque externe. Lance **Installer** depuis le menu, suis Calamares. L'installateur n'a pas pu être testé avant publication : essaie-le d'abord dans le mode live et garde ta sauvegarde.

## 7. Lancer des .exe

- Une fois : ouvre un terminal et lance `ardoise-wine-setup` (prépare Wine).
- Ensuite : double-clic sur un fichier `.exe`, ou `wine programme.exe`.
- Limites honnêtes sur ce matériel : les logiciels courants et les jeux légers ou anciens fonctionnent souvent ; les jeux récents sont trop lourds pour un i3 + HD Graphics 520 + 4 Go ; certains jeux avec anti-triche et la suite Adobe ne fonctionnent pas sous Wine.

## 8. Outils inclus

- `ardoise-info` : état de la mémoire, zram, disque, vidéo, Wine, batterie
- `ardoise-wine-setup` : prépare Wine

## Dépannage

- **« Unable to locate package X » pendant la construction** : retire la ligne `X` de `config/package-lists/ardoise.list.chroot` et relance.
- **Une option `lb config` est refusée** : consulte `build.log` (artefact `build-log`) et retire ou corrige l'option dans `auto/config`.
- **La clé ne démarre pas en UEFI** : désactive Secure Boot dans le BIOS le temps du test.
- **Le fond d'écran n'apparaît pas** : réglage manuel via Paramètres > Bureau.

## Structure du dépôt

```
auto/                          options live-build (config, build, clean)
config/package-lists/          logiciels et firmwares inclus
config/hooks/live/             étapes de construction (wine32, branding, réglages)
config/includes.chroot/        fichiers copiés tels quels dans le système
.github/workflows/build.yml    construction automatique de l'ISO
build.sh                       construction locale
assets/logo.svg                logo
```

## Licence

MIT pour ce dépôt (voir `LICENSE`). Les logiciels inclus gardent leurs licences d'origine.
