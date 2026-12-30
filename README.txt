FIDELY V0.15 — synchronisation Supabase de démonstration

1) Dans Supabase, ouvre SQL Editor > New query.
2) Ouvre le fichier supabase-setup.sql de ce ZIP, copie tout son contenu dans l'éditeur SQL, puis clique Run.
3) Publie le dossier Fidely sur GitHub Pages en remplaçant les fichiers de l'ancienne version par index.html.
4) Ouvre la même adresse sur PC et téléphone. Les deux appareils lisent/écrivent l'état partagé ; la page vérifie les changements environ toutes les 4 secondes.

IMPORTANT — prototype de test uniquement :
Les politiques SQL autorisent tout visiteur anonyme à lire et modifier l'unique état Fidely. Toute personne ayant l'URL du site peut potentiellement accéder aux données. Ne mets aucune vraie donnée client. Avant une utilisation réelle, il faudra ajouter l'authentification commerçant et des règles RLS par commerce.
La clé sb_publishable est une clé publique prévue pour le navigateur ; ne jamais ajouter de clé secret/service_role.
La sauvegarde locale automatique reste active en complément. Les brouillons de campagnes restent stockés localement sur chaque appareil dans cette version.
