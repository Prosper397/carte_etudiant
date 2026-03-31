# \#  Carte Étudiant — Application Flutter

# 

# Une application mobile Flutter qui affiche une liste de cartes d'étudiants avec leur nom, leur filière et leur note.

# 

# \---

# 

# \## 📱 Aperçu

# 

# L'application affiche une liste scrollable de cartes, chacune contenant :

# \- Le \*\*nom\*\* de l'étudiant

# \- La \*\*filière\*\* (Informatique, Mathématiques, Physique…)

# \- La \*\*note\*\* sur 20

# 

# \---

# 

# \##  Technologies utilisées

# 

# \- \[Flutter](https://flutter.dev/) 3.41.5 (Channel stable)

# \- Dart 3.11.3

# \- Material Design 3

# 

# \---

# 

# \##  Installation et lancement

# 

# \### Prérequis

# \- Flutter SDK installé (\[guide officiel](https://docs.flutter.dev/get-started/install))

# \- Android SDK configuré

# \- Un émulateur Android ou un appareil physique connecté

# 

# \### Étapes

# 

# ```bash

# \# Cloner le projet

# git clone https://github.com/Prosper397/carte\_etudiant.git

# 

# \# Aller dans le dossier

# cd carte\_etudiant

# 

# \# Installer les dépendances

# flutter pub get

# 

# \# Lancer l'application

# flutter run

# ```

# 

# \---

# 

# \##  Structure du projet

# 

# ```

# carte\_etudiant/

# ├── lib/

# │   └── main.dart        # Point d'entrée + tous les widgets

# ├── android/             # Configuration Android

# ├── pubspec.yaml         # Dépendances du projet

# └── README.md

# ```

# 

# \---

# 

# \##  Architecture du code

# 

# Le projet contient trois classes principales :

# 

# | Classe | Rôle |

# |--------|------|

# | `MonApp` | Widget racine, configure le thème et la navigation |

# | `PageAccueil` | Page principale avec la liste des étudiants |

# | `CarteEtudiant` | Widget réutilisable représentant une carte étudiant |

# 

# \---

# 

# \##  Auteur

# 

# \*\*Prosper\*\* — \[@Prosper397](https://github.com/Prosper397)

# 

# \---

# 

# \##  Licence

# 

# Ce projet est open source et disponible sous licence \[MIT](LICENSE).

