# 📱 Gestion de Produits - Flutter App

Une application Flutter moderne pour la gestion de produits avec stockage local (Hive) et synchronisation cloud (Firebase Firestore).

## 🎯 Fonctionnalités

- ✅ **Gestion de produits** - Ajouter, supprimer et visualiser des produits
- ❤️ **Système de favoris** - Marquer des produits comme favoris
- 🛒 **Panier d'achat** - Ajouter des produits au panier avec gestion des quantités
- 💾 **Stockage local** - Persistance des données avec Hive
- ☁️ **Synchronisation cloud** - Sauvegarde automatique sur Firebase Firestore
- 🎨 **Interface moderne** - Design Material 3 avec animations fluides

## 📸 Screenshots

### Page principale
<img src="gstpr_1.png" width="300" alt="Liste des produits">

### Détails du produit
<img src="gstpr_2.png" width="300" alt="Détails du produit">

### Ajouter un produit
<img src="gstpr_3.png" width="300" alt="Ajouter un produit">

### Page des favoris
<img src="gstpr_4.png" width="300" alt="Favoris">

### Panier d'achat
<img src="gstpr_5.png" width="300" alt="Panier">

## 🛠️ Technologies Utilisées

- **Flutter** - Framework UI multiplateforme
- **Hive** - Base de données locale NoSQL
- **Firebase Firestore** - Base de données cloud en temps réel
- **Material 3** - Design system moderne

## 📦 Dépendances
```yaml
dependencies:
  flutter:
    sdk: flutter
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  firebase_core: ^2.24.2
  cloud_firestore: ^4.13.6

dev_dependencies:
  hive_generator: ^2.0.1
  build_runner: ^2.4.6
```

## 🚀 Installation

### 1. Cloner le repository
```bash
git clone https://github.com/votre-username/gestion_produits.git
cd gestion_produits
```

### 2. Installer les dépendances
```bash
flutter pub get
```

### 3. Générer les adaptateurs Hive
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 4. Configuration Firebase

1. Créer un projet Firebase sur [Firebase Console](https://console.firebase.google.com/)
2. Ajouter une application Android
3. Télécharger `google-services.json` et le placer dans `android/app/`
4. Activer Firestore Database dans la console Firebase

### 5. Lancer l'application
```bash
flutter run
```

## 📂 Structure du Projet
```
lib/
├── main.dart                 # Point d'entrée de l'application
├── models/                   # Modèles de données
│   ├── product.dart
│   ├── cart_item.dart
│   └── favorite.dart
├── Service/                  # Services (Hive & Firebase)
│   └── hive_service.dart
└── widgets/                  # Pages de l'application
    ├── product_list_page.dart
    ├── cart_page.dart
    └── favorite_page.dart
```

## 💡 Fonctionnalités Détaillées

### Gestion des Produits
- Ajout de produits avec nom, prix et image (URL)
- Affichage en liste avec cartes élégantes
- Suppression avec confirmation
- Images avec chargement progressif

### Système de Favoris
- Ajouter/retirer des favoris d'un simple tap
- Badge de compteur sur l'icône favoris
- Page dédiée aux produits favoris
- Nettoyage automatique des favoris orphelins

### Panier d'Achat
- Ajout de produits au panier
- Gestion des quantités (+/-)
- Calcul automatique du total
- Suppression d'articles
- Confirmation de commande

### Persistance des Données
- **Hive** : Stockage local ultra-rapide
- **Firebase Firestore** : Synchronisation cloud automatique
- Nettoyage automatique des données invalides

## 🎨 Caractéristiques UI/UX

- Design Material 3
- Animations Hero pour les transitions
- Cards avec ombres et coins arrondis
- Snackbars informatives
- Dialogs de confirmation
- Badges de notification
- États vides avec illustrations
- Loading indicators pour les images

## 🔧 Configuration Minimale

- Flutter SDK: >=3.0.0
- Dart: >=3.0.0
- Android: minSdkVersion 21
- iOS: Platform version 11.0

## 📝 Utilisation

### Ajouter un Produit
```dart
final product = Product(
  id: DateTime.now().millisecondsSinceEpoch.toString(),
  name: 'Nom du produit',
  price: 999.99,
  image: 'https://example.com/image.jpg',
);

HiveService.addProduct(product);
```

### Ajouter au Panier
```dart
HiveService.addToCart(product);
```

### Gérer les Favoris
```dart
HiveService.toggleFavorite(productId);
```


## 👨‍💻 Auteur

 Naoum.youssef@outlook.com


## 🙏 Remerciements

- [Flutter](https://flutter.dev/)
- [Hive](https://docs.hivedb.dev/)
- [Firebase](https://firebase.google.com/)
- [Material Design](https://m3.material.io/)

---
