# IHEC Campus Manager 🎓

## Application de Gestion des Clubs et Événements Universitaires

Application Java développée pour l'IHEC Carthage, permettant la gestion complète des clubs étudiants, des événements et des inscriptions.

![Java](https://img.shields.io/badge/Java-17+-orange)
![Swing](https://img.shields.io/badge/GUI-Swing-blue)
![POO](https://img.shields.io/badge/Paradigme-POO-green)

---

## 📋 Fonctionnalités

### 🏠 Tableau de Bord
- Vue d'ensemble des statistiques (étudiants, clubs, événements)
- Liste des événements à venir
- Interface intuitive et moderne

### 👨‍🎓 Gestion des Étudiants
- Ajouter, modifier et supprimer des étudiants
- Recherche par nom ou numéro étudiant
- Gestion des filières et années d'étude

### 🏛️ Gestion des Clubs
- Création et modification de clubs
- Catégorisation (Culturel, Sportif, Académique, etc.)
- Gestion des membres (ajout/retrait)
- Suivi de l'activité des clubs

### 📅 Gestion des Événements
- Création d'événements avec capacité limitée
- Inscription/désinscription des participants
- Suivi du statut (Planifié, En cours, Terminé, Annulé)
- Association aux clubs organisateurs

---

## 🏗️ Architecture du Projet

```
IHECCampusManager/
├── src/main/java/com/ihec/
│   ├── IHECCampusManager.java      # Point d'entrée
│   ├── model/                       # Classes métier
│   │   ├── Personne.java           # Classe abstraite
│   │   ├── Etudiant.java           # Hérite de Personne
│   │   ├── ResponsableClub.java    # Hérite d'Etudiant
│   │   ├── Club.java               # Gestion des clubs
│   │   └── Evenement.java          # Gestion des événements
│   ├── view/                        # Interface graphique
│   │   ├── MainFrame.java          # Fenêtre principale
│   │   ├── IHECButton.java         # Bouton personnalisé
│   │   ├── RoundedPanel.java       # Panneau arrondi
│   │   └── panels/                  # Panneaux de contenu
│   │       ├── AccueilPanel.java
│   │       ├── EtudiantsPanel.java
│   │       ├── ClubsPanel.java
│   │       └── EvenementsPanel.java
│   ├── controller/                  # Logique métier
│   │   └── CampusController.java   # Singleton
│   └── util/                        # Utilitaires
│       └── DesignConstants.java    # Constantes de design
└── src/main/resources/
    └── images/
        └── logo.webp               # Logo IHEC
```

---

## 🎯 Principes POO Appliqués

### Encapsulation
- Attributs privés dans toutes les classes
- Accès via getters et setters
- Copie défensive pour les collections

### Héritage
```
Personne (abstract)
    └── Etudiant
            └── ResponsableClub
```

### Polymorphisme
- Méthodes abstraites `getRole()` et `getDescription()` dans `Personne`
- Redéfinition dans les classes filles
- Comportement spécifique selon le type d'objet

### Abstraction
- Classe `Personne` abstraite
- Interface commune pour tous les types de personnes

### Autres patterns
- **Singleton** : `CampusController` pour centraliser la logique
- **MVC** : Séparation Model-View-Controller
- **Agrégation** : Relations Club-Membres, Événement-Participants

---

## 🎨 Design

L'interface est inspirée des couleurs du logo IHEC :
- **Bleu IHEC** (#003366) - Couleur principale
- **Rouge IHEC** (#CC0000) - Couleur d'accent
- **Blanc** - Fond et texte

### Caractéristiques UI
- Navigation latérale moderne
- Panneaux avec coins arrondis et ombres
- Boutons avec effets de survol
- Tables triables et filtrables
- Dialogues modaux pour les formulaires

---

## 🚀 Compilation et Exécution

### Prérequis
- Java JDK 11 ou supérieur
- (Optionnel) Un IDE comme IntelliJ IDEA, Eclipse ou VS Code

### Compilation manuelle

```bash
# Naviguer vers le dossier du projet
cd IHECCampusManager

# Créer le dossier de sortie
mkdir -p out

# Compiler tous les fichiers Java
javac -d out -sourcepath src/main/java src/main/java/com/ihec/*.java src/main/java/com/ihec/**/*.java

# Exécuter l'application
java -cp out com.ihec.IHECCampusManager
```

### Avec le script fourni (Windows)

```powershell
# Exécuter le script de compilation
.\compile.bat
```

---

## 📸 Captures d'écran

### Écran d'accueil
- Statistiques en temps réel
- Événements à venir
- Navigation intuitive

### Gestion des clubs
- Liste des clubs avec filtres
- Détails complets
- Gestion des membres

### Gestion des événements
- Calendrier des événements
- Inscriptions en ligne
- Suivi des statuts

---

## 👥 Données de Démonstration

L'application est pré-chargée avec des données de démonstration :
- 5 étudiants de différentes filières
- 4 clubs (Entrepreneuriat, Sport, Culturel, Tech)
- 4 événements à venir
- Inscriptions aux clubs et événements

---

## 📝 License

Projet académique - IHEC Carthage

© 2024 IHEC Campus Manager

---

## 🤝 Contribution

Ce projet est développé dans le cadre d'un cours de programmation orientée objet à l'IHEC Carthage.

---

**Développé avec ❤️ pour l'IHEC Carthage**
