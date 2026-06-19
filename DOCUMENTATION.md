# 🎓 Student Faculty Hub - Mobile Application Documentation

This document provides a technical breakdown of the mobile application's core architecture, system design, feature modules, and technology stack. The platform is engineered to function as a high-performance, real-time student portal connecting seamlessly to our AWS cloud backend.

---

## 🛠️ Technology Stack

The application leverages a modern, decoupled stack prioritizing cross-platform efficiency, responsive layout management, and reactive data flow:

* **Framework:** Flutter (Dart) — High-performance UI engine utilizing modern Material 3 design widgets.
* **State Management:** Flutter BLoC / Cubit Pattern — Enforces an absolute separation of business logic from UI rendering, guaranteeing immutable state transitions.
* **Network Layer:** Dio HTTP Client — Advanced networking module engineered with concurrent request handling, global base routing, and dynamic timeouts.
* **Backend Infrastructure:** AWS EC2 Virtual Machine Instance (`http://ec2-32-193-183-223.compute-1.amazonaws.com`).
* **API Standardization:** RESTful Architecture mapped with OpenAPI / Swagger schema validations.

---

## 🏛️ Architectural Pattern: Clean Architecture + MVVM

The software architecture is implemented using a **Feature-First Clean Architecture** approach, blended with the **MVVM (Model-View-ViewModel)** design pattern. Each feature module contains three highly isolated boundaries:

```text
lib/features/your_feature/
├── data/                  # DATA LAYER (Models, Repositories, Data Sources)
│   ├── models/            # JSON Serialization & Data Transfer Objects (DTOs)
│   └── repositories/      # Network implementations enforcing data contracts
├── cubit/                 # STATE / VIEWMODEL LAYER (Business Logic)
│   ├── feature_cubit.dart
│   └── feature_state.dart
└── presentation/          # VIEW LAYER (UI Layout components)
    └── views/             # Pure declarative Material 3 Widget trees