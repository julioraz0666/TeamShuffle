# TeamShuffle

Application statique sans installation locale. Double tirage indépendant Fisher–Yates, Web Crypto avec rejet du biais modulo. Équipes de deux, une équipe de trois si impair. Un projet unique par équipe. Historique, export CSV, impression PDF et publication cloud.

## Test hors ligne sur Mac
Décompresser, ouvrir Terminal dans TeamShuffle et lancer `python3 -m http.server 8000 --bind 127.0.0.1 --directory public`. Ouvrir http://localhost:8000. Le mode local ne charge aucun SDK distant et ne requiert pas de connexion. Il n'est pas un mode administrateur sécurisé : historique local modifiable, pas de partage distant. Si Python est indisponible, utiliser un serveur statique déjà installé.

## Firebase (une seule configuration en ligne)
1. https://console.firebase.google.com/ : créer un projet, ajouter une application Web, copier son objet de configuration dans `public/config.mjs` à la place de `null`. Ce n'est pas une clé privée.
2. Authentication > Sign-in method : activer Email/Password. Users : créer l'utilisateur administrateur. Copier son UID dans `firestore.rules` à la place de `REMPLACER_PAR_UID_ADMIN`.
3. Créer Cloud Firestore en mode production. Dans Rules, coller le contenu de `firestore.rules` et publier. Ne jamais utiliser des règles ouvertes. Les règles limitent les écritures à cet UID. Les résultats publiés sont accessibles par identifiant, mais pas listables publiquement. Ne publier qu'avec accord des participants. Le retrait d'une publication nécessite la console Firebase.
4. Créer un site Firebase Hosting dans la console si nécessaire.

## GitHub et déploiement sans npm local
Créer un dépôt privé sur https://github.com/new et suivre les commandes Git affichées pour pousser ce dossier (inclure les fichiers cachés). Dans le dépôt : Settings > Secrets and variables > Actions. Créer la variable `FIREBASE_PROJECT_ID` avec l'identifiant du projet. Créer le secret `FIREBASE_SERVICE_ACCOUNT` avec le JSON du compte de service autorisé à déployer Hosting, selon https://github.com/FirebaseExtended/action-hosting-deploy/blob/main/docs/service-account.md . Ne jamais mettre ce JSON dans le dépôt. Le workflow fourni teste et déploie Hosting sur main ou manuellement (Actions). Les règles Firestore sont publiées séparément à l'étape précédente. Vérifier les règles après chaque modification. Si le workflow échoue, vérifier les rôles IAM et les quotas. Les téléchargements Node et CLI sont effectués sur le runner distant.

## Limites
Le tirage est fait dans le navigateur : même avec un générateur cryptographique, un administrateur technique peut manipuler le client ou relancer un tirage. Les enregistrements cloud sont en création seule côté client, pas inviolables vis-à-vis du propriétaire Firebase. Pas de garantie d'équité auditée ni de backend de confiance. Les noms homonymes doivent être distingués. Historique affiché : 100 derniers tirages. Firebase nécessite Internet, un compte et une configuration réelle. Tests unitaires : `node --test tests/*.test.mjs` (facultatif localement). Documentation : https://firebase.google.com/docs/web/alt-setup et https://firebase.google.com/docs/hosting/github-integration .
# TeamShuffle
