# Déploiement GitHub Pages

Ce site est une simple page statique en HTML/CSS. Pour le déployer sur GitHub Pages, suis ces étapes :

1. Ouvre un terminal dans le dossier `/Users/macbookair/Desktop/iamastery`.
2. Initialise le dépôt Git si ce n'est pas déjà fait :

   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   ```

3. Crée un dépôt sur GitHub. Par exemple `iamastery`.
4. Ajoute le dépôt distant :

   ```bash
   git remote add origin https://github.com/<ton-nom-utilisateur>/iamastery.git
   git branch -M main
   git push -u origin main
   ```

5. Va sur GitHub dans ton dépôt, puis dans `Settings` > `Pages`.
6. Dans la section GitHub Pages, sélectionne la branche `main` et le dossier `/root`.
7. Enregistre. Ton site sera disponible en quelques minutes à :

   ```text
   https://<ton-nom-utilisateur>.github.io/iamastery/
   ```

### Option : utiliser `gh`

Si tu as l'outil GitHub CLI installé, tu peux créer le dépôt automatiquement :

```bash
gh repo create iamastery --public --source=. --remote=origin --push
```

### Script de déploiement

Tu peux aussi utiliser le script `deploy.sh` pour initialiser Git et pousser ton site :

```bash
chmod +x deploy.sh
./deploy.sh
```

### Astuce
- Si tu veux que la page s'affiche directement depuis la racine du dépôt, laisse le dossier sur `/root`.
- Si tu veux un nom de domaine personnalisé, tu peux ajouter un fichier `CNAME` plus tard.
