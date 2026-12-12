# Mon planning : version hébergée (iPhone + Windows)

L'app est faite de fichiers statiques : il n'y a rien à compiler.
- **Supabase** gère ton compte et synchronise tes données entre le PC et l'iPhone.
- **Google Agenda** est relié directement, avec ton propre accès Google.

Compte environ 30 minutes la première fois.

```
index.html            l'app
config.js             tes 3 clés (à remplir)
manifest.webmanifest  nom, couleurs et icônes de l'app installée
sw.js                 ouverture hors connexion et notifications
icons/                icône soleil/lune (iPhone, Windows, favicon)
supabase.sql          la table et ses règles de sécurité
vercel.json           réglages de cache pour Vercel
```

---

## 1. Supabase (compte + synchro) : environ 10 min

1. Crée un compte gratuit sur **supabase.com**, puis **New project**. Choisis un mot de passe de base de données et la région **Europe (Paris ou Frankfurt)**.
2. Dans **SQL Editor**, clique sur **New query**, colle tout le contenu de `supabase.sql`, puis clique sur **Run**.
3. Dans **Project Settings › API**, copie :
   - **Project URL** dans `SUPABASE_URL` de `config.js`
   - **anon public key** dans `SUPABASE_ANON_KEY`
4. Dans **Authentication › Sign In / Providers › Email**, tu peux désactiver **Confirm email** pour te connecter sans passer par le lien de confirmation.

> La clé « anon » n'est pas secrète : les règles de `supabase.sql` font que chaque compte ne voit que ses propres données.

## 2. GitHub + Vercel (hébergement) : environ 5 min

1. Crée un dépôt GitHub (par exemple `mon-planning`), puis envoie-y le dossier :
   ```bash
   cd mon-planning
   git init && git add . && git commit -m "Mon planning"
   git branch -M main
   git remote add origin https://github.com/TON-PSEUDO/mon-planning.git
   git push -u origin main
   ```
2. Sur **vercel.com**, clique sur **Add New › Project**, importe le dépôt, choisis **Framework Preset : Other** et ne remplis rien d'autre. Clique ensuite sur **Deploy**.
3. Note ton adresse, par exemple `https://mon-planning-xxx.vercel.app`.
4. Dans Supabase › **Authentication › URL Configuration**, mets cette adresse dans **Site URL**.

Chaque `git push` met l'app à jour automatiquement.

## 3. Google Agenda : environ 15 min

1. Va sur **console.cloud.google.com** et crée un projet (par exemple « Mon planning »).
2. Dans **APIs & Services › Library**, cherche **Google Calendar API**, puis clique sur **Enable**.
3. Configure **APIs & Services › OAuth consent screen** :
   - type **External**, nom de l'app : « Mon planning », ton e-mail ;
   - scopes : ajoute `.../auth/calendar` ;
   - dans **Test users**, ajoute **ton adresse Gmail**. L'app reste en mode « Test », ce qui suffit pour un usage personnel.
4. Dans **APIs & Services › Credentials**, clique sur **Create credentials › OAuth client ID** :
   - type **Web application** ;
   - dans **Authorized JavaScript origins**, ajoute ton adresse Vercel (`https://mon-planning-xxx.vercel.app`) et, si tu veux tester en local, `http://localhost:3000`.
5. Copie le **Client ID** dans `GOOGLE_CLIENT_ID` de `config.js`, puis fais un `git push`.

Dans l'app, va dans **Réglages › Compte et Google Agenda › Connecter Google Agenda**. Tes agendas apparaissent, y compris tes calendriers iCloud et Efrei si tu y es abonné dans Google.

> Google limite ce type de connexion à **1 heure**. Ensuite, l'app la renouvelle d'elle-même au premier appui sur l'écran : une fenêtre Google s'ouvre et se ferme toute seule. Si ça ne marche pas, utilise le bouton « Reconnecter Google Agenda ».

## 4. Installer l'app

**iPhone**
1. Ouvre ton adresse Vercel dans **Safari**.
2. Touche **Partager**, puis **Sur l'écran d'accueil**, puis **Ajouter**.
3. L'icône soleil/lune apparaît et l'app s'ouvre en plein écran. Connecte-toi avec ton e-mail et ton mot de passe.

**Windows (Edge, recommandé)**
1. Ouvre ton adresse dans **Edge**.
2. Clique sur **⋯ › Applications › Installer ce site en tant qu'application**.
3. Pour le lancement au démarrage du PC : va sur `edge://apps`, ouvre **Mon planning** et active **Démarrage automatique lors de la connexion de l'appareil**.

**Windows (Chrome)**
1. Clique sur l'icône d'installation dans la barre d'adresse.
2. Pour le démarrage : appuie sur Windows + R, tape `shell:startup`, puis copie dans ce dossier le raccourci « Mon planning » du menu Démarrer.

## 5. Récupérer tes données de la version Claude

1. Dans l'app sur Claude, va dans **Réglages › Préférences › Exporter mes données (.json)**.
2. Dans l'app hébergée, va dans **Réglages › Compte et Google Agenda › Importer (.json)** et choisis ce fichier.

Tes tâches, habitudes, objectifs, routines et bilans arrivent d'un coup. Les événements Google n'ont pas besoin d'être transférés : ils sont déjà dans ton agenda.

## Bon à savoir
- **Rappels** : ils s'affichent quand l'app est ouverte. Sur Windows, active « Activer les notifications » dans Réglages pour recevoir aussi une notification système.
- **Sans `config.js` rempli**, l'app marche quand même, mais tes données restent dans l'appareil, sans synchro ni Google.
- **Assistant IA** : non inclus dans cette version. Il demanderait une clé d'API Anthropic et une petite fonction serveur sur Vercel.
- **Changer l'icône** : remplace les fichiers du dossier `icons/` en gardant les mêmes noms et tailles.
