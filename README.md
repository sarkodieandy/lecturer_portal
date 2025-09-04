# GAF Lecturer Portal - Instructor Dashboard MVP

A comprehensive Flutter web application for military instructors to manage courses, students, quizzes, and certificates in the Ghana Armed Forces Learning Management System.

## Features

### 🔐 Authentication
- **Supabase Integration**: Secure email/password authentication
- **Role-based Access**: Automatic instructor role detection
- **Session Management**: Persistent login with logout functionality

### 📊 Dashboard
- **Welcome Header**: Personalized greeting with instructor name
- **Quick Stats Cards**: Active courses, assigned students, completed courses, notifications
- **Quick Actions**: Create Course, Assign Course, Create Quiz buttons
- **Recent Activity Feed**: Real-time updates on student enrollments, quiz submissions, course completions

### 📚 Course Management
- **Courses List**: Table/grid view with course name, category, status, enrolled students
- **Course Builder**: Upload course details, lessons (video, PDF, slides, text)
- **Drag & Drop**: Reorder lessons with intuitive interface
- **Publish System**: Save as draft or publish to make visible to trainees

### 👥 Student Assignment
- **Assign Course Page**: Select course and assign to multiple students
- **Search & Filter**: Find trainees by name, rank, or unit
- **Progress Tracking**: Monitor completion status and quiz scores
- **Assignment Management**: Track assigned courses with progress percentages

### 📝 Quiz & Assessment Management
- **Quiz Builder**: Create multiple-choice, true/false, and short answer questions
- **Question Management**: Set correct answers, scoring, and time limits
- **Results Tracking**: View trainee scores, completion dates, and performance analytics
- **Export Options**: Download results as CSV/PDF

### 🏆 Certificates Management
- **Auto-generation**: Certificates created automatically upon course completion
- **Approval System**: Instructors can approve/revoke certificates
- **Export Reports**: Generate trainee completion reports
- **Certificate Tracking**: Monitor issued certificates and their status

### 📢 Messaging & Announcements
- **Announcements Page**: Post messages for all assigned trainees
- **Priority System**: Set announcement priority (low, medium, high, critical)
- **Target Audience**: Send to specific students or all trainees
- **Notification Integration**: Appears in trainee app notifications

### ⚙️ Profile & Settings
- **Profile Management**: Update instructor details (name, email, rank, unit)
- **Password Change**: Secure password update functionality
- **Preferences**: Configure notification settings and app preferences
- **Quick Stats**: View personal statistics and achievements

## Technical Stack

- **Framework**: Flutter 3.9.0+
- **State Management**: Provider
- **Authentication**: Supabase
- **UI Framework**: Material Design with custom Army theme
- **Responsive Design**: Mobile, tablet, and desktop support
- **Animations**: Custom micro-interactions and page transitions

## Project Structure

```
lib/
├── animations/          # Custom animations and transitions
├── models/             # Data models (Course, Student, Quiz, etc.)
├── providers/          # State management providers
├── screens/            # Main application screens
├── services/           # Authentication and API services
├── theme/              # Custom Army-themed styling
├── utils/              # Utility functions and helpers
└── widgets/            # Reusable UI components
```

## Getting Started

### Prerequisites
- Flutter SDK 3.9.0 or higher
- Dart SDK 3.0.0 or higher
- Supabase account and project

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd lecturer_portal
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Supabase**
   - Create a Supabase project
   - Update `lib/main.dart` with your Supabase URL and anon key
   - Set up the required database tables (instructors, courses, students, etc.)

4. **Run the application**
   ```bash
   flutter run -d chrome
   ```

### Database Schema

The application requires the following Supabase tables:

- `instructors` - Instructor profiles and authentication
- `courses` - Course information and metadata
- `students` - Student profiles and enrollment data
- `assignments` - Course assignments and progress tracking
- `quizzes` - Quiz questions and configurations
- `quiz_submissions` - Student quiz responses and scores
- `certificates` - Certificate generation and approval
- `announcements` - Instructor announcements and messages

## Key Features Implementation

### Authentication Flow
1. User enters email/password on login screen
2. Supabase authenticates credentials
3. System checks instructor role in database
4. Redirects to dashboard with personalized content

### Course Assignment Flow
1. Instructor selects course from available courses
2. Searches and filters students by various criteria
3. Selects multiple students for assignment
4. System creates assignment records in database
5. Students receive notifications in mobile app

### Quiz Management Flow
1. Instructor creates quiz with questions and settings
2. Links quiz to specific lesson or course
3. Publishes quiz for student access
4. Students complete quiz in mobile app
5. Results are automatically graded and stored
6. Instructor can view analytics and export results

## Responsive Design

The application is fully responsive with three breakpoints:
- **Mobile**: < 768px (stacked layout, touch-optimized)
- **Tablet**: 768px - 1024px (hybrid layout)
- **Desktop**: > 1024px (full sidebar and multi-column layout)

## Customization

### Theme
The application uses a custom Army theme with:
- Military green color scheme
- Professional typography
- Consistent spacing and sizing
- Accessibility-compliant contrast ratios

### Branding
- GAF logo integration
- Military imagery and backgrounds
- Professional color palette
- Consistent iconography

## Future Enhancements

- **Direct Messaging**: Chat interface between instructors and students
- **Advanced Analytics**: Detailed performance metrics and insights
- **File Management**: Enhanced file upload and organization
- **Offline Support**: Offline course creation and management
- **Multi-language**: Support for multiple languages
- **API Integration**: RESTful API for external system integration

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is proprietary software developed for the Ghana Armed Forces. All rights reserved.

## Support

For technical support or questions, please contact the development team or refer to the internal documentation.