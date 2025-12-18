# LifeHub - Mini projet Flutter

Application Flutter de gestion de taches avec Firebase, navigation avancee, animations et planification quotidienne.

## Prerequis
- Flutter SDK (3.38+)
- Projet Firebase configure via FlutterFire (auth email/mot de passe, Firestore)

## Installation
1) `flutter create . --project-name mini_projet_flutter` (si plateformes absentes)
2) `flutterfire configure` puis remplacer `lib/firebase_options.dart` et ajouter `google-services.json` / `GoogleService-Info.plist`
3) `flutter pub get`
4) `flutter run`

## Fonctionnalites
- Auth Firebase email/mot de passe, persistance de session.
- Firestore : CRUD taches avec priorite (basse/normale/haute) et echeance, toggle termine/suppression.
- Planning/Today : vue taches du jour, en retard, a venir, filtres priorite + date.
- Animations : Lottie (splash), Hero (cartes/avatars/taches), AnimatedOpacity/Container/Switcher.
- Navigation : routes nommees, Drawer, BottomNavigationBar (Dashboard / Planning / Taches), 10+ ecrans.
- Etat : Provider + ChangeNotifier (auth, taches).
- Gestion erreurs/chargement : SnackBar, CircularProgressIndicator, messages de retry.

## Ecrans
1. Splash anime
2. Connexion
3. Inscription
4. HomeShell (bottom nav + drawer)
5. Dashboard (stats, apercus)
6. Planning/Today (sections jour/retard/a venir, filtres)
7. Liste des taches
8. Detail tache
9. Ajout tache
10. Profil
11. Parametres
