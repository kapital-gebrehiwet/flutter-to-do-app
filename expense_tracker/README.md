# 🚀 Todo App - Flutter Portfolio Project

A feature-rich, production-ready Todo application built with Flutter, demonstrating modern mobile app development practices and best patterns.

![Flutter](https://img.shields.io/badge/Flutter-3.9+-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.9+-0175C2?logo=dart&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green)

## ✨ Features

### Core Functionality
- ✅ **CRUD Operations** - Create, Read, Update, and Delete todos
- 📝 **Rich Todo Details** - Title, description, due dates, categories, and priorities
- 🔍 **Search** - Real-time search across todos
- 🎯 **Smart Filtering** - Filter by All, Active, Completed, or Overdue
- 💾 **Data Persistence** - Todos saved locally using SharedPreferences
- 📊 **Statistics Dashboard** - Visual insights into your productivity

### Advanced Features
- 🏷️ **Categories** - Organize todos (Personal, Work, Shopping, Health, Education, Other)
- ⚡ **Priority Levels** - High, Medium, Low priority with visual indicators
- 📅 **Due Dates** - Set deadlines with overdue highlighting
- ✅ **Completion Tracking** - Mark todos as complete with timestamps
- 🎨 **Material Design 3** - Modern, beautiful UI with dark mode support
- 📱 **Responsive Design** - Works seamlessly on all screen sizes
- 🔄 **Pull to Refresh** - Refresh your todo list with a simple gesture

### User Experience
- 🎯 **Smart Sorting** - Todos automatically sorted by priority, due date, and creation time
- ⚠️ **Overdue Alerts** - Visual indicators for overdue todos
- 📈 **Progress Tracking** - Completion rate and statistics
- 🗑️ **Bulk Actions** - Delete all completed todos at once
- 🎨 **Color-Coded** - Visual categorization with colors and icons

## 📸 Screenshots

*Add screenshots of your app here*

## 🏗️ Architecture

### Project Structure
```
lib/
├── main.dart                 # App entry point
├── models/
│   └── todo_model.dart      # Todo data model with categories and priorities
├── services/
│   └── todo_service.dart    # Data persistence layer (SharedPreferences)
├── screens/
│   ├── home_screen.dart     # Main screen with list, search, and filters
│   └── stats_screen.dart    # Statistics and analytics screen
└── widgets/
    ├── todo_card.dart       # Reusable todo card component
    └── todo_form_dialog.dart # Add/Edit todo dialog
```

### Design Patterns
- **Separation of Concerns** - Models, Services, Screens, and Widgets are separated
- **State Management** - Using Flutter's built-in `setState` for state management
- **Service Layer** - Abstracted data persistence for easy testing and maintenance
- **Reusable Components** - Modular widgets for better code reusability

## 🛠️ Technologies Used

- **Flutter** - Cross-platform UI framework
- **Dart** - Programming language
- **SharedPreferences** - Local data storage
- **Material Design 3** - Modern UI design system
- **Intl** - Internationalization and date formatting

## 📦 Installation

### Prerequisites
- Flutter SDK (3.9 or higher)
- Dart SDK (3.9 or higher)
- Android Studio / VS Code with Flutter extensions

### Setup
1. Clone the repository:
```bash
git clone https://github.com/yourusername/todo-app-flutter.git
cd todo-app-flutter
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 🎯 Key Learning Points

This project demonstrates:

1. **State Management** - Managing complex state with StatefulWidget
2. **Data Persistence** - Saving and loading data from local storage
3. **List Management** - Efficiently handling dynamic lists with ListView.builder
4. **Form Handling** - Creating and validating forms
5. **Navigation** - Navigating between screens
6. **Search & Filter** - Implementing search and filter functionality
7. **Material Design** - Building beautiful UIs with Material Design 3
8. **Code Organization** - Structuring a Flutter project for scalability

## 🚀 Future Enhancements

- [ ] Cloud sync with Firebase
- [ ] User authentication
- [ ] Collaborative todos (sharing)
- [ ] Recurring todos
- [ ] Todo templates
- [ ] Rich text descriptions
- [ ] File attachments
- [ ] Notifications and reminders
- [ ] Export/Import functionality
- [ ] Multiple languages support

## 📝 Code Quality

- ✅ Clean, readable, and well-commented code
- ✅ Follows Flutter best practices
- ✅ Proper error handling
- ✅ Type-safe with strict typing
- ✅ Responsive design
- ✅ Accessibility considerations

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👨‍💻 Author

**Your Name**
- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [Your LinkedIn](https://linkedin.com/in/yourprofile)
- Portfolio: [Your Portfolio](https://yourportfolio.com)

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design team for the design system
- All open-source contributors

---

⭐ If you found this project helpful, please give it a star!
