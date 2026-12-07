# Contribuer à Ardoise OS

- Ajouter un logiciel : ajoute son nom dans `config/package-lists/ardoise.list.chroot`.
- Ajouter un réglage système : place le fichier dans `config/includes.chroot/` en respectant le chemin final (ex. `config/includes.chroot/etc/...`).
- Ajouter une étape de construction : crée un script `config/hooks/live/NNNN-nom.hook.chroot`.
- Teste toujours l'ISO en mode live sur une clé USB avant de proposer un changement.
- Garde l'esprit du projet : léger (4 Go de RAM), simple, compatible .exe.
