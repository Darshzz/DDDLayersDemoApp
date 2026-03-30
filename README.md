# DDDLayersDemoApp
A sample iOS application demonstrating how to structure apps using Domain-Driven Design (DDD) with MVVM. Showcases clean separation of concerns, use cases for business logic, and a scalable folder structure with support for fakes/mocks to enable testability and faster development.

This project demonstrates a practical approach to building scalable iOS applications using Domain-Driven Design (DDD) combined with MVVM architecture.

It clearly separates responsibilities across layers:
* Domain Layer → Business logic (Entities, UseCases)
* Data Layer → API handling, DTOs, and mapping
* Infrastructure Layer → Networking, persistence, and external dependencies
* Presentation Layer (MVVM) → UI, ViewModels, and state management
  
The project also includes a structured Fakes/Mocks layer, enabling easy testing, SwiftUI previews, and development without relying on real APIs.
Focused on keeping architecture clean, testable, and practical without over-engineering.

<img width="1325" height="1116" alt="mermaid-diagram" src="https://github.com/user-attachments/assets/711fe047-7bc3-43da-aa5e-835c1d63d47e" />
