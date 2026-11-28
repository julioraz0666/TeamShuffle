# TeamShuffle — Supabase
Sans installation : `python3 -m http.server 8000 --bind 127.0.0.1 --directory docs`.
1. Créer un projet Supabase, exécuter schema.sql une seule fois dans SQL Editor.
2. Authentication > Users : créer un utilisateur email/mot de passe, copier son UID. Dans SQL Editor : `insert into public.admins(id) values ('UID_ICI');`. Désactiver les inscriptions publiques dans les paramètres Auth.
3. Dans docs/config.mjs remplacer null par `{url:'https://xxx.supabase.co',key:'sb_publishable_...'}`. Ne jamais utiliser la clé secret/service_role.
4. Publier le dossier sur GitHub. Settings > Pages > Deploy from a branch > main > /docs. Dépôt public nécessaire sur GitHub Free.
5. Vérifier login, tirage, historique, publication, accès anonyme interdit aux tirages privés. En mode local (config null), pas de sécurité admin ni partage cloud. Le tirage navigateur peut être manipulé par un admin technique; aucune garantie indépendante contre les relances. Les résultats publics ne sont pas listables via API, mais toute personne connaissant le lien peut lire les noms. Publier avec accord. Retrait via SQL Editor. Les données sont stockées en JSON par tirage, pas dans six tables normalisées. Tests cloud à effectuer sur le projet réel.
