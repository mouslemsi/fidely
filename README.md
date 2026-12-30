# Fidely V0.13 — inscription client (démo locale)

## Nouveautés
- Formulaire d'inscription client accessible via `?inscription=1`.
- QR code et lien d'inscription dans la rubrique « Aperçu client ».
- Création d'une carte client avec identifiant QR personnel après validation du formulaire.
- Le formulaire exige un nom et au moins un moyen de contact (e-mail ou téléphone).
- La carte créée s'ouvre automatiquement après l'inscription.

## Limites
Cette version reste une démonstration locale. Les clients créés par le formulaire sont enregistrés dans le `localStorage` du navigateur courant et ne sont pas synchronisés avec d'autres appareils. Le QR d'inscription est donc un prototype : il ne permet pas encore une inscription réelle depuis le téléphone d'un client si celui-ci n'a pas accès au même navigateur et aux mêmes données. Pour le vrai parcours QR/NFC en boutique, il faudra héberger Fidely et connecter une base de données. Les QR codes sont générés par un service externe et nécessitent Internet.

Ouvrir `index.html` dans un navigateur. Les fonctions caméra nécessitent HTTPS ou localhost.
