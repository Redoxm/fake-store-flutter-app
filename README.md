# Fake Store E-Commerce App

A Flutter e-commerce application built with Clean Architecture, BLoC state management, and Dependency Injection.

## Features

✅ User Authentication (Login with Fake Store API)  
✅ Product Listing with Lazy Loading (Infinite Scroll)  
✅ Product Details Screen  
✅ Shopping Cart Management  
✅ Wishlist Functionality  
✅ Persistent Storage (Cart & Wishlist)  
✅ Bottom Navigation  
✅ Clean Architecture

## Tech Stack

- **Flutter** - UI Framework
- **BLoC** - State Management
- **GetIt** - Dependency Injection
- **Dio** - HTTP Client
- **GoRouter** - Navigation
- **SharedPreferences** - Local Storage
- **CachedNetworkImage** - Image Caching

## Architecture

```
lib/
├── config/          # DI & Router configuration
├── data/            # Models, Repositories, Data Sources
├── domain/          # Entities (Business Logic)
└── presentation/    # UI, BLoCs, Screens
```

## Setup Instructions

1. Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/fake-store-flutter-app.git
cd fake-store-flutter-app
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the app:

```bash
flutter run
```

## Login Credentials

- **Username**: `johnd`
- **Password**: `m38rmF$`

## API

This app uses [Fake Store API](https://fakestoreapi.com/)

## Time Estimate

**Total Development Time: 16-18 hours**

Breakdown:

- Project Setup & Architecture: 2 hours
- Data Layer (Models, Repositories, API): 3 hours
- BLoC Implementation: 4 hours
- UI Screens Development: 5-6 hours
- Testing & Bug Fixes: 2-3 hours

## Screenshots

![welcome page](image.png)
![alt text](image-1.png)
![alt text](image-2.png)

## Developer

Developed by Luqman

## License

MIT License
