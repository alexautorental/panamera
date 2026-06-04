# Panamera Color Assistant Firebase Hosting

This folder is ready for Google Firebase Hosting.

Files:

- `public/index.html` - interactive color assistant entry page.
- `public/panamera_google_assistant_assets/` - generated masks, swatches, and base renders.
- `public/panamera_official_assets/` - exact Porsche factory-color render assets.
- `firebase.json` - hosting config.
- `.firebaserc.example` - copy to `.firebaserc` after choosing a Firebase project ID.
- `deploy_after_login.sh` - deploy helper after Firebase login and project selection.

Deploy:

```bash
cd /Users/alex/Documents/Codex/2026-06-04/files-mentioned-by-the-user-media/outputs/panamera_firebase_hosting_site
npx --yes firebase-tools login
npx --yes firebase-tools projects:list
cp .firebaserc.example .firebaserc
```

Edit `.firebaserc` and replace `YOUR_FIREBASE_PROJECT_ID` with the project ID.

```bash
npx --yes firebase-tools deploy --only hosting
```

or:

```bash
./deploy_after_login.sh
```

After deploy, Firebase returns a public URL such as:

```text
https://YOUR_FIREBASE_PROJECT_ID.web.app
```

That is the correct client link: no install, no password, opens directly in the browser.
