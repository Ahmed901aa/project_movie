# Movie App

A beautiful and modern Flutter movie discovery app with a clean, dark-themed UI. This app provides a comprehensive movie browsing experience with features like movie listings, categories, search, and user settings.

## Features

### 🏠 Home Screen
- **Featured Movies Carousel**: Showcase popular movies with smooth page transitions
- **Category Quick Access**: Easy navigation to different movie genres
- **Trending Movies**: Horizontal scrolling list of trending content
- **Search Bar**: Quick search functionality for movies and actors

### 🎬 Movie List Screen
- **Dual View Modes**: Switch between list and grid views
- **Advanced Filtering**: Filter movies by genre, rating, and release date
- **Sorting Options**: Sort by popularity, rating, release date, or title
- **Swipe Actions**: Swipe to add movies to favorites or watchlist
- **Movie Cards**: Rich movie information with posters, ratings, and details

### 📂 Category Screen
- **Genre Categories**: Browse movies by different genres
- **Visual Category Cards**: Color-coded category cards with movie counts
- **Category Descriptions**: Brief descriptions for each category

### ⚙️ Settings Screen
- **Profile Management**: Edit profile and manage favorites
- **App Preferences**: Customize notifications, theme, and playback settings
- **Content Settings**: Language selection and video quality preferences
- **Support Options**: Help center, feedback, and app information

## Project Structure

```
lib/
├── main.dart                          # App entry point
├── home/
│   ├── screen/
│   │   └── home_screen.dart          # Main home screen
│   └── view/
│       └── widgets/
│           ├── featured_movie_card.dart
│           ├── movie_category_section.dart
│           └── search_bar_widget.dart
├── movie/
│   ├── view/
│   │   ├── screens/
│   │   │   └── movie_list_screen.dart
│   │   └── widgets/
│   │       ├── movie_card.dart
│   │       └── movie_filter_bottom_sheet.dart
│   ├── data/
│   │   ├── data_source/
│   │   ├── models/
│   │   └── repository/
│   └── view_model/
├── category/
│   ├── view/
│   │   ├── category_screen.dart
│   │   └── widgets/
│   │       └── category_card.dart
│   └── data/
│       └── models/
├── settings/
│   └── view/
│       ├── settings_screen.dart
│       └── widgets/
│           ├── settings_tile.dart
│           └── settings_section.dart
├── shared/
│   └── widgets/
│       ├── loading_widget.dart
│       ├── error_widget.dart
│       └── custom_button.dart
└── resource/
    ├── data/
    │   ├── data_source/
    │   ├── models/
    │   └── repository/
    ├── view/
    │   └── widgets/
    └── view_model/
```

## Dependencies

The app is configured with the following packages in `pubspec.yaml`:

### UI & Images
- `cached_network_image: ^3.4.1` - Efficient image caching
- `carousel_slider_plus: ^7.0.1` - Enhanced carousel functionality
- `flutter_screenutil: ^5.9.3` - Responsive UI scaling
- `flutter_slidable: ^3.1.1` - Swipe actions
- `auto_size_text: ^3.0.0` - Auto-sizing text widgets
- `colornames: ^0.1.0` - Color name utilities
- `flutter_svg: ^2.0.10+` - SVG support
- `flutter_native_splash: ^2.4.1` - Native splash screens
- `readmore: ^3.0.0` - Expandable text
- `smooth_page_indicator: ^1.2.0+3` - Page indicators

### State Management & Data
- `provider: ^6.0.5` - State management
- `shared_preferences: ^2.1.1` - Local storage

### Utilities
- `url_launcher: ^6.1.10` - Launch external URLs
- `fluttertoast: ^8.2.1` - Toast notifications
- `permission_handler: ^10.4.0` - Permission management
- `image_picker: ^0.8.7+4` - Image selection
- `path_provider: ^2.0.15` - File system paths
- `open_file: ^3.2.1` - File opening
- `blocked: ^6.0.1` - Blocking functionality
- `intl: ^0.18.1` - Internationalization

## Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK
- Android Studio / VS Code
- Android/iOS device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd movies
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## Design Features

### Color Scheme
- **Primary**: Deep Purple (#673AB7)
- **Background**: Dark (#0F0F0F)
- **Surface**: Dark Gray (#1A1A1A)
- **Text**: White with various opacity levels
- **Accent**: Amber for ratings

### UI Components
- **Modern Cards**: Rounded corners with subtle borders
- **Smooth Animations**: Page transitions and interactions
- **Responsive Design**: Adapts to different screen sizes
- **Dark Theme**: Optimized for low-light viewing

## Future Enhancements

- [ ] Movie detail screens with trailers
- [ ] User authentication and profiles
- [ ] Offline movie storage
- [ ] Push notifications
- [ ] Social features (reviews, ratings)
- [ ] Advanced search filters
- [ ] Movie recommendations
- [ ] Watchlist synchronization

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Screenshots

The app features a modern, dark-themed interface with:
- Smooth carousel animations
- Intuitive navigation
- Rich movie information display
- Responsive grid and list views
- Comprehensive settings panel

## Support

For support, email support@movieapp.com or create an issue in the repository.