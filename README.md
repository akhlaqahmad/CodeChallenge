# Work Experience iOS App

## Overview

This is a SwiftUI-based iOS application developed as a coding test for **Seek Asia's Jora platform**. The app allows users to manage their work experience entries with features to add, edit, and delete work experiences. It includes a sophisticated job title picker with search functionality powered by a comprehensive job titles database.

## 📱 Features

### Core Functionality
- **Work Experience Management**: Add, edit, and delete work experience entries
- **Job Title Search**: Intelligent job title picker with real-time search
- **Company Information**: Store and manage company names for each experience
- **Data Persistence**: Local data management with proper state handling
- **Limit Control**: Maximum of 10 work experience entries per user

### UI/UX Features
- **Modern SwiftUI Design**: Clean, responsive interface following iOS design guidelines
- **Custom Design System**: JoraUI component library with consistent styling
- **Navigation**: Proper navigation flow with custom back buttons
- **Form Validation**: Input validation with proper error handling
- **Search Interface**: Dedicated job title search with "not found" states
- **Responsive Layout**: Adaptive layouts for different screen sizes

## 🏗️ Architecture

The application follows **MVVM (Model-View-ViewModel)** architecture pattern with clean separation of concerns:

### Project Structure

```
Sources/
├── Models/                    # Data models
│   ├── JobTitle.swift        # Job title data structure
│   └── WorkExperience.swift  # Work experience data model
├── ViewData/                 # View-specific data models
│   └── WorkExperienceViewData.swift
├── DTO/                      # Data Transfer Objects
│   └── JobTitleData.swift    # JSON mapping structure
├── View/                     # SwiftUI Views
│   ├── WorkExperiencesListView.swift    # Main list view
│   ├── WorkExperienceFormView.swift     # Add/Edit form
│   ├── WorkExperienceCardView.swift     # Individual experience card
│   └── JobTitlePickerView.swift         # Job title search interface
├── ViewModel/                # Business logic layer
│   ├── WorkExperiencesListViewModel.swift
│   ├── WorkExperienceFormViewModel.swift
│   └── JobTitlePickerViewModel.swift
├── Services/                 # Data services
│   ├── JobTitleService.swift    # Job title API simulation
│   └── DataLoader.swift         # JSON data loading utility
├── Repositories/             # Data access layer
│   └── JobTitleRepository.swift # Job title data repository
├── JoraUI/                   # Custom UI component library
│   ├── Buttons/              # Button styles and components
│   ├── ColorTokens/          # Design system colors
│   ├── Navigation/           # Navigation components
│   ├── Typography/           # Font and text styles
│   └── Utilities/            # Reusable UI utilities
└── Extensions/               # Swift extensions
    └── String+NotEmpty.swift # String validation helpers
```

### Architecture Patterns

1. **MVVM Pattern**: Clear separation between Views, ViewModels, and Models
2. **Repository Pattern**: Abstracted data access through repositories
3. **Service Layer**: Business logic encapsulated in service classes
4. **Dependency Injection**: Proper dependency management throughout the app
5. **Protocol-Oriented Programming**: Interfaces for testability and flexibility

## 🔧 Technical Implementation

### Data Management
- **Local JSON Database**: 10,000+ job titles stored in `job-titles.json`
- **Async Data Loading**: Simulated network delays for realistic user experience
- **Caching Strategy**: Repository-level caching for performance optimization
- **State Management**: Reactive programming with `@Published` and `@ObservableObject`

### Key Components

#### JobTitleService
```swift
class JobTitleService {
    func getJobTitles() async throws -> [JobTitle]
    // Simulates network delay (0.5-3.0 seconds)
    // Loads and parses job-titles.json
}
```

#### WorkExperiencesListViewModel
- Manages the list of work experiences
- Handles CRUD operations (Create, Read, Update, Delete)
- Coordinates with form view model for editing
- Implements proper state management

#### JobTitlePickerViewModel
- Real-time search functionality
- Filters through 10,000+ job titles
- Handles loading states and error conditions
- Provides smooth user experience with async operations

### UI Components

#### Custom Design System (JoraUI)
- **Color Tokens**: Comprehensive color system with light/dark mode support
- **Typography**: Branded font system with consistent text styles
- **Button Styles**: Primary, Secondary, and Label button variations
- **Navigation**: Custom navigation container with proper state management
- **Layout**: Consistent spacing system using `LayoutSpacing`

## 📊 Data Structure

### Job Titles Database
The app includes a comprehensive job titles database with over 10,000 entries covering various industries:

```json
{
  "role": "accountantsAuditors",
  "jobTitle": "accountant"
}
```

Categories include:
- Accounting & Auditing
- Engineering & Technology
- Healthcare & Medical
- Education & Training
- Sales & Marketing
- And many more...

### Work Experience Model
```swift
struct WorkExperience: Hashable {
    let jobTitle: String
    let businessName: String
}
```

## 🚀 Getting Started

### Requirements
- iOS 15.0+
- Xcode 14.0+
- Swift 5.7+

### Installation
1. Clone the repository
2. Open `CodeChallenge.xcworkspace` in Xcode
3. Build and run the project on simulator or device

### Running the App
1. Launch the app to see the work experience list
2. Tap "Add" to create a new work experience
3. Use the job title field to search and select from available titles
4. Enter company name and save
5. Edit existing entries by tapping the edit icon
6. Delete entries using the delete button in edit mode

## 🧪 Testing

The project includes comprehensive testing setup:

### Test Structure
- **Unit Tests**: `UnitTests/WorkExperienceTests.swift`
- **UI Tests**: `UITests/WorkExperienceUITests.swift`
- **Launch Tests**: `UITests/WorkExperienceUITestsLaunchTests.swift`

### Test Coverage
- ViewModel logic testing
- Data service testing
- UI flow testing
- Performance testing

## 📱 Screenshots

The app demonstrates the following user flows:

### Requirement 1: Work Experience List & Add Functionality
<img src="CodeChallenge-requirement1.png" alt="Work Experience List View" width="300">

*Main list view showing work experience entries with add functionality and clean interface design.*

### Requirement 2: Job Title Search & Selection
<img src="CodeChallenge-requirement2.png" alt="Job Title Search Interface" width="300">

*Intelligent job title picker with real-time search through 10,000+ job titles, showing search results and "not found" states.*

### Requirement 3: Work Experience Form & Edit Mode
<img src="CodeChallenge-requirement3.png" alt="Work Experience Form" width="300">

*Comprehensive form interface for adding/editing work experience with job title selection and company input fields.*

## 🎯 Code Quality Features

### Best Practices Implemented
- **Clean Architecture**: Proper separation of concerns
- **Error Handling**: Comprehensive error management
- **Performance Optimization**: Efficient data loading and caching
- **Accessibility**: VoiceOver support and accessibility features
- **Memory Management**: Proper object lifecycle management
- **Code Reusability**: Modular components and utilities

### Design Patterns
- **MVVM**: Model-View-ViewModel architecture
- **Repository Pattern**: Data access abstraction
- **Observer Pattern**: Reactive state management
- **Factory Pattern**: Object creation and dependency injection
- **Strategy Pattern**: Different button styles and behaviors

## 🔮 Future Enhancements

Potential improvements for the application:
- **Data Persistence**: Core Data or SQLite integration
- **Cloud Sync**: iCloud or server synchronization
- **Advanced Search**: Fuzzy search and autocomplete
- **Categories**: Job title categorization and filtering
- **Export**: PDF or CSV export functionality
- **Analytics**: Usage tracking and insights

## 👨‍💻 Author

**Akhlaq Ahmad**
- Developed for Seek Asia - Jora Platform coding test
- Implementation date: July 2025

## 📄 License

This project was created as part of a coding assessment for Seek Asia and is intended for evaluation purposes.

---

*This application showcases modern iOS development practices using SwiftUI, MVVM architecture, and clean code principles. It demonstrates proficiency in iOS app development, user interface design, and software architecture patterns.*
