# Dijeau Adaptations — Gestion des passages DREAL

Application interne pour organiser les passages à la DREAL des véhicules modifiés :

- **Véhicules** : liste des véhicules avec modèle, VIN, N° OR, usage (Public / Non public / Privé)
- **Priorités** : chaque véhicule a une priorité P1 (passe en premier) à P5 (plus tard)
- **Dates** : une date de passage DREAL prévue est assignée à chaque véhicule, avec une vue **Planning DREAL** par date
- **Fiche de contrôle DREAL** : les mécaniciens cochent chaque composant installé/contrôlé (fiche réglementaire Dijeau) et indiquent **Conforme / Non conforme**. Les points affichés s'adaptent à l'usage du véhicule
- **Avancement** : barre de progression par véhicule ; le statut (À préparer / En cours / Prêt DREAL / Passé DREAL) est calculé automatiquement
- **Sauvegarde** : automatique et locale (dans le navigateur), avec **Export / Import JSON** pour sauvegarder ou transférer les données

## Installation (Windows 11)

1. Télécharger le dépôt (ou copier les fichiers `index.html` et `install.bat` sur le poste)
2. Double-cliquer sur **`install.bat`**
3. Deux raccourcis sont créés : sur le **Bureau** et dans le **menu Démarrer** (« Dijeau DREAL »)
4. Double-cliquer sur le raccourci pour lancer l'application dans le navigateur par défaut

> L'application est un fichier HTML autonome : aucune connexion Internet n'est nécessaire.
> Pour la désinstaller : double-cliquer sur **`uninstall.bat`**.

## Utilisation

1. Cliquer sur **« + Ajouter un véhicule »** : renseigner modèle, VIN, N° OR, usage, priorité et date DREAL prévue
2. Ouvrir la **Fiche DREAL** du véhicule : cocher chaque composant au fur et à mesure de l'installation, puis choisir Conforme / Non conforme
3. Consulter le **Planning DREAL** pour voir l'ordre des passages par date
4. Quand le véhicule est passé : bouton **« Marquer passé DREAL »** sur sa fiche
5. **Exporter** régulièrement un fichier JSON de sauvegarde (bouton en haut à droite)

## Couleurs

Palette de l'entreprise : bleu principal `#0057A4` (sans logo).
