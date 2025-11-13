# OTT App - Clean Architecture

This document describes the Clean Architecture implementation of the OTT App.

## Architecture Overview

The app follows **Clean Architecture** principles with clear separation of concerns across three main layers:

### 1. Domain Layer (`Domain/`)
The core business logic layer, independent of frameworks and UI.

- **Entities** (`Entities/`): Core business models
  - `ContentEntity.swift`: Main content entity with all properties
  
- **Use Cases** (`UseCases/`): Business logic operations
  - `GetFeaturedContentUseCase.swift`: Fetch featured content
  - `GetContentByGenreUseCase.swift`: Fetch content by genre
  - `SearchContentUseCase.swift`: Search content
  - `GetContentByIdUseCase.swift`: Fetch content by ID
  
- **Repository Protocols** (`Repositories/`): Abstract data access
  - `ContentRepositoryProtocol.swift`: Defines data access interface

### 2. Data Layer (`Data/`)
Handles data sources and repository implementations.

- **Data Sources** (`DataSources/`): Data fetching implementations
  - `ContentDataSourceProtocol.swift`: Data source interface
  - `MockContentDataSource.swift`: Mock implementation with sample data
  
- **Repositories** (`Repositories/`): Repository implementations
  - `ContentRepository.swift`: Implements `ContentRepositoryProtocol`

### 3. Presentation Layer (`Presentation/`)
UI and presentation logic.

- **ViewModels** (`ViewModels/`): Presentation logic
  - `HomeViewModel.swift`: Manages home screen state
  - `SearchViewModel.swift`: Manages search functionality
  - `ContentDetailViewModel.swift`: Manages content detail state
  
- **Views** (`Views/`): SwiftUI views
  - `HomeView.swift`: Main home screen
  - `SearchView.swift`: Search screen
  - `ContentDetailView.swift`: Content detail screen
  - `VideoPlayerView.swift`: Video player screen
  
- **Components** (`Components/`): Reusable UI components
  - `ContentCardView.swift`: Content card component
  - `CategoryRowView.swift`: Category row component
  - `FeaturedContentView.swift`: Featured content component
  - `GenreTagView.swift`: Genre tag component
  - `RatingView.swift`: Rating display component
  - `ContentInfoView.swift`: Content info display component

### 4. Core (`Core/`)
Shared infrastructure and utilities.

- **Dependency Injection** (`DependencyInjection/`): DI container
  - `DIContainer.swift`: Centralized dependency injection

## Dependency Flow

```
Presentation Layer
    ↓ (depends on)
Domain Layer (Use Cases)
    ↓ (depends on)
Data Layer (Repositories)
    ↓ (depends on)
Data Sources
```

## Key Principles

1. **Separation of Concerns**: Each layer has a single responsibility
2. **Dependency Inversion**: High-level modules don't depend on low-level modules
3. **Testability**: Each layer can be tested independently
4. **Reusability**: Components and use cases can be reused across the app
5. **Maintainability**: Changes in one layer don't affect others

## Reusable Components

All UI components are designed to be reusable:

- `ContentCardView`: Displays content with thumbnail and rating
- `CategoryRowView`: Horizontal scrolling category row
- `FeaturedContentView`: Large featured content banner
- `GenreTagView`: Genre badge component
- `RatingView`: Star rating display
- `ContentInfoView`: Year, duration, and rating info
- `PrimaryButton` & `SecondaryButton`: Styled button components
- `IconButton`: Icon-only button component

## Dependency Injection

The `DIContainer` provides a centralized way to:
- Create and manage dependencies
- Provide ViewModels with their required use cases
- Swap implementations (e.g., mock data source for real API)

## Usage Example

```swift
// Creating a view with dependency injection
let viewModel = DIContainer.shared.makeHomeViewModel()
HomeView(viewModel: viewModel)

// Or use default initialization
HomeView() // Uses DIContainer.shared internally
```

## Benefits

1. **Scalability**: Easy to add new features
2. **Testability**: Each component can be unit tested
3. **Maintainability**: Clear structure makes code easy to understand
4. **Flexibility**: Easy to swap implementations (e.g., API vs Mock)
5. **Reusability**: Components can be used across different screens

