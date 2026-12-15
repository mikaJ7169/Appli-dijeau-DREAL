# Dijeau Adaptations — Gestion des passages DREAL

Application interne pour organiser les passages à la DREAL des véhicules modifiés :

- **Véhicules** : liste des véhicules avec modèle, **n° de châssis (5 chiffres)**, N° OR, usage (Public / Non public / Privé). Aucun champ n'est obligatoire à la création (modèle ou châssis suffit) ; les infos restent **modifiables** ensuite via le bouton « Modifier » de la fiche
- **Priorités** : calculées automatiquement par le logiciel — P1 = date DREAL la plus proche, jusqu'à P5
- **Dates** : une date de passage DREAL prévue est assignée à chaque véhicule, avec une vue **Planning DREAL** par date
- **Fiche de contrôle DREAL** : les mécaniciens cochent chaque composant installé/contrôlé (fiche réglementaire Dijeau) et indiquent **Conforme / Non conforme**. Les points affichés s'adaptent à l'usage du véhicule. Cocher une case fait remonter le véhicule en haut de la liste (sans faire défiler la page)
- **Défauts** : les points **non conformes** font passer le véhicule au statut **« À corriger »** ; ils apparaissent en rouge, avec un récapitulatif « défauts à résoudre » en haut de la fiche et un **champ de note pour chaque défaut observé** ; les véhicules concernés sont surlignés en rouge dans la liste et le planning
- **Onglet « Installations » (hors DREAL)** : checklist des installations à faire dans chaque véhicule :
  1. **Créer une pièce** (nom + catégorie) et l'**assigner à un véhicule**
  2. **Catégories définies par l'utilisateur** (champ « nouvelle catégorie » toujours disponible lors de l'ajout d'une pièce) ; la catégorie **« Toutes les installations »** existe de base et regroupe automatiquement toutes les pièces enregistrées
  3. **Glisser-déposer** une pièce sur un véhicule, ou sélectionner la pièce puis « Assigner » ; cocher la pièce une fois installée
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
