# Requirements Document

## Introduction

This document specifies the requirements for converting the ResuMatch AI application from React/TypeScript to Flutter. The conversion aims to achieve pixel-perfect replication of the existing UI while maintaining all functionality and implementing Flutter best practices. The Flutter application will support mobile (iOS and Android), tablet, and desktop platforms with responsive design.

## Glossary

- **System**: The Flutter ResuMatch AI application
- **User**: The individual using the application to optimize their resume
- **ATS**: Applicant Tracking System - software that scans and ranks resumes
- **Optimization_Item**: A saved resume optimization result with job details and match score
- **Analysis_Result**: The output from AI processing containing match score, feedback, and optimized content
- **Bullet_Point**: A single accomplishment statement in a resume
- **Match_Score**: A percentage (0-100) indicating how well a resume matches a job description
- **Local_Storage**: On-device persistent storage using SharedPreferences
- **Navigation_Stack**: The Flutter navigation system managing screen transitions
- **Widget_Tree**: The hierarchical structure of Flutter UI components
- **Material_Design**: Google's design system implemented via Flutter Material 3
- **Responsive_Layout**: UI that adapts to different screen sizes (mobile, tablet, desktop)
- **Custom_Painter**: Flutter class for drawing custom graphics (e.g., score gauge)
- **State_Management**: System for managing application state across screens
- **File_Picker**: Package for selecting files from device storage
- **API_Client**: HTTP client for communicating with backend resume analysis service
- **Toast_Notification**: Temporary message displayed to User
- **Carousel**: Horizontally swipeable content container (used in onboarding)
- **Design_Token**: Predefined design values (colors, spacing, typography)


## Requirements

### Requirement 1: Application Architecture and State Management

**User Story:** As a developer, I want a well-structured Flutter application architecture, so that the codebase is maintainable and scalable.

#### Acceptance Criteria

1. THE System SHALL implement clean architecture with separation of presentation, domain, and data layers
2. THE System SHALL use a state management solution (Provider, Riverpod, or Bloc) for managing application state
3. THE System SHALL organize code into feature-based modules (onboarding, dashboard, optimization_wizard, analysis, profile)
4. THE System SHALL define models for OptimizedBullet, AnalysisResult, and OptimizationItem matching the TypeScript interfaces
5. THE System SHALL implement repository pattern for data access (local storage and API)
6. THE System SHALL use dependency injection for service management
7. THE System SHALL separate UI widgets into reusable components
8. THE System SHALL implement navigation service for programmatic route management


### Requirement 2: Design System Implementation

**User Story:** As a developer, I want a comprehensive design system, so that the UI is consistent and matches the React application.

#### Acceptance Criteria

1. THE System SHALL define color constants for Slate (neutral), Blue (primary), Emerald (success), Red (error), and Amber (warning) color families
2. THE System SHALL implement typography system with font weights from 400-800 and sizes from 10px to 30px
3. THE System SHALL define spacing constants in 4px increments (spacing1=4, spacing2=8, up to spacing12=48)
4. THE System SHALL define border radius constants (radiusSm=8px to radius2xl=24px)
5. THE System SHALL use Material Symbols Outlined icon font or equivalent Flutter icons
6. THE System SHALL create a ThemeData object encapsulating all design tokens
7. THE System SHALL implement text styles matching the React application (heading1, heading2, body, caption, etc.)
8. THE System SHALL define shadow constants for elevation levels


### Requirement 3: Onboarding Screen

**User Story:** As a User, I want to see an onboarding carousel when I first launch the app, so that I understand the app's value proposition.

#### Acceptance Criteria

1. WHEN the app launches for the first time, THE System SHALL display the onboarding screen
2. THE System SHALL display a 3-slide carousel with images, titles, and descriptions
3. THE System SHALL allow User to swipe horizontally between slides or tap navigation dots
4. THE System SHALL display a "Skip" button in the top-right corner on all slides
5. THE System SHALL display a "Next" button on slides 1-2 and "Get Started" button on slide 3
6. WHEN User completes onboarding or taps Skip, THE System SHALL save onboarding_completed flag to Local_Storage
7. WHEN User completes onboarding, THE System SHALL navigate to the dashboard screen
8. WHEN User has completed onboarding previously, THE System SHALL skip onboarding and show dashboard on launch
9. THE System SHALL display carousel indicators showing current slide position (1 of 3, 2 of 3, 3 of 3)
10. THE System SHALL use the exact slide content from the React application (titles, descriptions, images)


### Requirement 4: Dashboard Screen

**User Story:** As a User, I want to see my recent optimizations and access key features, so that I can quickly navigate the application.

#### Acceptance Criteria

1. THE System SHALL display a sticky app bar with "ResuMatch AI" branding and user account button
2. THE System SHALL display a personalized greeting ("Hello, Alex!") and motivational subtitle
3. THE System SHALL display a prominent CTA banner for creating new optimizations
4. WHEN User taps the CTA banner, THE System SHALL navigate to Step 1 (Job Post) of the optimization wizard
5. THE System SHALL display a "Recent Optimizations" section showing the 3 most recent items
6. FOR EACH Optimization_Item, THE System SHALL display company logo, role title, company name, match score badge, and date
7. WHEN User taps an Optimization_Item card, THE System SHALL navigate to the Analysis Complete screen with that item's data
8. THE System SHALL display an "AI Pro Tip" section with helpful suggestions
9. THE System SHALL display desktop navigation (Home, History, Profile) when screen width >= 768px
10. THE System SHALL display bottom navigation bar (Home, History, Profile) when screen width < 768px
11. THE System SHALL load optimization history from Local_Storage on screen initialization
12. WHEN no optimization history exists, THE System SHALL load default seed data with 3 sample optimizations


### Requirement 5: Job Description Input Screen (Step 1)

**User Story:** As a User, I want to input a job description, so that the AI can analyze my resume against it.

#### Acceptance Criteria

1. THE System SHALL display a progress stepper showing "Step 1 of 3" with visual progress bar
2. THE System SHALL display two tabs: "Paste text" and "Paste LinkedIn URL"
3. WHEN "Paste text" tab is active, THE System SHALL display a multi-line text input accepting up to 5000 characters
4. THE System SHALL display real-time character count (current/5000) below the text input
5. THE System SHALL display real-time word count below the text input
6. WHEN character count exceeds 4500, THE System SHALL display character counter in red
7. THE System SHALL display an informational message: "AI works best with 200+ words"
8. WHEN "Paste LinkedIn URL" tab is active, THE System SHALL display a URL input field
9. THE System SHALL display a "Next" or "Continue" button
10. WHEN job description is empty AND User taps Next, THE System SHALL disable the button (no action)
11. WHEN job description is provided AND User taps Next, THE System SHALL navigate to Step 2 (Resume Upload)
12. THE System SHALL persist job description text in state for later use
13. THE System SHALL display informational cards explaining Smart Extraction and Data Privacy features
14. WHEN User taps back button, THE System SHALL navigate to dashboard screen


### Requirement 6: Resume Upload Screen (Step 2)

**User Story:** As a User, I want to upload my resume, so that the AI can analyze and optimize it.

#### Acceptance Criteria

1. THE System SHALL display a progress stepper showing "Step 2 of 3" with visual progress (step 1 complete, step 2 active)
2. THE System SHALL display a file upload dropzone with drag-and-drop functionality
3. WHEN no file is selected, THE System SHALL display upload prompt with cloud_upload icon and "Choose file" button
4. WHEN User taps "Choose file" button, THE System SHALL open device file picker
5. THE System SHALL accept PDF, DOC, DOCX, and TXT file formats
6. WHEN User selects a file, THE System SHALL display file name, file size, and upload confirmation visual
7. WHEN User selects a file, THE System SHALL attempt to read file content as text
8. WHEN file is uploaded, THE System SHALL display "Replace file" button
9. WHEN file is uploaded, THE System SHALL display "Continue" button
10. THE System SHALL provide a "Edit / Paste Plain Text Directly" toggle button
11. WHEN plain text editor is shown, THE System SHALL display a multi-line text area for direct text input
12. WHEN User taps Continue, THE System SHALL navigate to Processing screen
13. WHEN User taps back button, THE System SHALL navigate to Step 1 (Job Post) screen
14. THE System SHALL display feature badges: "PDF, DOCX supported", "Secure & Private", "Instant Analysis"
15. THE System SHALL display an "AI Pro Tip" section about PDF format advantages


### Requirement 7: Processing Screen (Step 3)

**User Story:** As a User, I want to see processing progress while the AI analyzes my resume, so that I know the system is working.

#### Acceptance Criteria

1. WHEN processing screen loads, THE System SHALL immediately initiate API call to backend analysis endpoint
2. THE System SHALL display an animated circular progress indicator with rotating animation
3. THE System SHALL display a rotating set of status messages every 2.5 seconds
4. THE System SHALL cycle through exactly 5 status messages: "Analyzing job requirements...", "Optimizing keywords for ATS...", "Scoring experience relevance...", "Formatting bullet points...", "Finalizing your career profile..."
5. THE System SHALL display a countdown timer starting at 13 seconds
6. THE System SHALL display a linear progress bar filling from 15% to 98% over the countdown duration
7. THE System SHALL display descriptive subtext about AI processing
8. WHEN countdown reaches 0 OR API response is received, THE System SHALL navigate to Analysis Complete screen
9. IF API call fails, THE System SHALL use fallback mock data with 87% match score
10. WHEN User taps back button, THE System SHALL cancel API request and navigate to Step 2 (Resume Upload)
11. THE System SHALL display psychology icon (brain) in the center of circular progress indicator
12. THE System SHALL animate the progress smoothly without jumps


### Requirement 8: Analysis Complete Screen

**User Story:** As a User, I want to see my resume analysis results, so that I can understand how well my resume matches the job.

#### Acceptance Criteria

1. THE System SHALL display a circular score gauge visualizing the Match_Score from 0-100%
2. WHEN screen loads, THE System SHALL animate the score gauge from 0% to actual Match_Score over 1 second
3. THE System SHALL display Match_Score as large centered text inside the gauge
4. THE System SHALL display feedback text from Analysis_Result
5. THE System SHALL display skill tags for each item in keySkillsAdded array
6. THE System SHALL display "Download ATS PDF" button as primary action
7. THE System SHALL display "Download Styled PDF" button as secondary action
8. WHEN User taps Download button, THE System SHALL trigger system print/PDF export dialog
9. THE System SHALL display "Edit manually" link below download buttons
10. WHEN User taps "Edit manually", THE System SHALL navigate to Comparison View screen
11. THE System SHALL display resume preview pane on the right side (desktop) or below (mobile)
12. THE System SHALL provide two tabs in preview: "ATS-Friendly" and "Original Style"
13. WHEN "ATS-Friendly" tab is active, THE System SHALL highlight optimized bullet points with emerald background
14. WHEN "Original Style" tab is active, THE System SHALL display original bullet point text without highlighting
15. THE System SHALL provide zoom in and zoom out floating buttons for preview pane
16. WHEN User taps zoom button, THE System SHALL scale preview content by ±0.1 with min 0.7 and max 1.3
17. WHEN User taps back button, THE System SHALL navigate to dashboard screen
18. THE System SHALL use Custom_Painter or equivalent to draw the circular gauge with SVG-like quality


### Requirement 9: Comparison View Screen

**User Story:** As a User, I want to compare original and optimized bullet points side-by-side, so that I can review and edit changes before saving.

#### Acceptance Criteria

1. THE System SHALL display two scrollable columns: "Original Resume" (left) and "AI Optimized" (right)
2. THE System SHALL synchronize scrolling between both columns (scrolling one scrolls the other)
3. FOR EACH Bullet_Point, THE System SHALL display original text in left column and optimized text in right column
4. THE System SHALL highlight the highlightedPhrase in optimized bullet points with emerald background
5. THE System SHALL group bullet points by job role with role headers
6. WHEN User hovers over a bullet point (desktop), THE System SHALL display an edit icon button
7. WHEN User taps edit icon, THE System SHALL replace bullet point text with an editable text input field
8. WHEN User presses Enter or taps check icon, THE System SHALL save the edited text
9. THE System SHALL display "AI Score: 94/100" badge in the header
10. THE System SHALL display "Reset Changes" button
11. WHEN User taps "Reset Changes", THE System SHALL restore all bullet points to original AI recommendations
12. THE System SHALL display "Approve and Proceed" button
13. WHEN User taps "Approve and Proceed", THE System SHALL save the optimization to Local_Storage
14. WHEN optimization is saved, THE System SHALL display a Toast_Notification: "Optimization successfully saved to history!"
15. WHEN optimization is saved, THE System SHALL navigate back to Analysis Complete screen
16. WHEN User edits a bullet point, THE System SHALL display a Toast_Notification: "Bullet point modified successfully!"
17. WHEN User taps back button, THE System SHALL navigate to Analysis Complete screen without saving changes
18. THE System SHALL use ScrollController to implement synchronized scrolling


### Requirement 10: Profile Screen

**User Story:** As a User, I want to view and manage my profile settings, so that I can customize my account preferences.

#### Acceptance Criteria

1. THE System SHALL display user profile photo with edit button overlay
2. THE System SHALL display user name ("Alex Chen") and location/title subtitle
3. THE System SHALL display profile badges: "Verified Profile" and "Early Adopter"
4. THE System SHALL display subscription status card showing "Pro Plan - Active"
5. THE System SHALL display subscription billing date
6. THE System SHALL display AI credits usage with progress bar (e.g., "650 / 1000 AI credits remaining")
7. THE System SHALL display "Manage Subscription" button
8. WHEN User taps "Manage Subscription", THE System SHALL display Toast_Notification: "Opening subscription billing portal..."
9. THE System SHALL display "Saved Templates" section with list of template cards
10. FOR EACH template, THE System SHALL display icon, template name, last used date, and chevron
11. WHEN User taps a template card, THE System SHALL display Toast_Notification with template name
12. THE System SHALL display "Account Settings" section with options list
13. THE System SHALL provide settings options: Notifications, Privacy, Security, Help & Support, Logout
14. WHEN User taps a settings option (except Logout), THE System SHALL display Toast_Notification indicating the action
15. WHEN User taps Logout, THE System SHALL display Toast_Notification: "Logging out of ResuMatch AI..."
16. THE System SHALL display "Refer a Friend" card with invite link functionality
17. WHEN User taps "Get Invite Link", THE System SHALL copy invite URL to clipboard
18. WHEN invite link is copied, THE System SHALL display Toast_Notification: "Invite link copied to clipboard!"
19. WHEN User taps back button, THE System SHALL navigate to dashboard screen
20. WHEN User taps profile photo edit button, THE System SHALL display Toast_Notification: "Uploading new photo..."


### Requirement 11: Local Data Persistence

**User Story:** As a User, I want my optimization history to persist between app sessions, so that I don't lose my work.

#### Acceptance Criteria

1. THE System SHALL use SharedPreferences package for Local_Storage operations
2. THE System SHALL save optimization history to Local_Storage after each new optimization
3. THE System SHALL save onboarding_completed flag to Local_Storage after onboarding completion
4. WHEN app launches, THE System SHALL load optimization history from Local_Storage
5. WHEN app launches, THE System SHALL check onboarding_completed flag
6. THE System SHALL serialize OptimizationItem objects to JSON before saving to Local_Storage
7. THE System SHALL deserialize JSON to OptimizationItem objects when loading from Local_Storage
8. IF Local_Storage is empty on first launch, THE System SHALL initialize with 3 default seed optimizations
9. THE System SHALL store optimization history under key "resumatch_optimizations"
10. THE System SHALL store onboarding flag under key "resumatch_onboarding_done"
11. IF JSON deserialization fails, THE System SHALL fall back to default seed data
12. THE System SHALL save data within 100ms of optimization completion


### Requirement 12: API Integration

**User Story:** As a User, I want the app to communicate with the backend AI service, so that my resume is analyzed accurately.

#### Acceptance Criteria

1. THE System SHALL use the http or dio package for HTTP requests
2. THE System SHALL send POST request to "/api/analyze" endpoint with job description and resume text
3. THE System SHALL set Content-Type header to "application/json" for API requests
4. THE System SHALL include jobDescription and resumeText fields in request body
5. WHEN API response status is 200-299, THE System SHALL parse response JSON to AnalysisResult object
6. WHEN API response status is 400-599, THE System SHALL use fallback mock AnalysisResult
7. WHEN network request times out after 30 seconds, THE System SHALL use fallback mock AnalysisResult
8. WHEN device is offline, THE System SHALL use fallback mock AnalysisResult
9. THE System SHALL implement AnalysisResult.fromJson() factory constructor for deserialization
10. THE System SHALL log API errors for debugging purposes
11. THE System SHALL not display error dialogs to User (silently fall back to mock data)
12. THE System SHALL complete API request or fallback within 30 seconds


### Requirement 13: Navigation and Routing

**User Story:** As a User, I want smooth navigation between screens, so that the app feels responsive and intuitive.

#### Acceptance Criteria

1. THE System SHALL use named routes for all screen navigation
2. THE System SHALL define routes for: "/", "/onboarding", "/dashboard", "/step-job-post", "/step-resume-upload", "/processing", "/analysis-complete", "/comparison-view", "/profile"
3. THE System SHALL implement page transition animations matching Material Design guidelines
4. WHEN User taps back button, THE System SHALL pop current route from Navigation_Stack
5. WHEN User completes onboarding, THE System SHALL replace onboarding route with dashboard route (no back navigation)
6. WHEN User taps bottom navigation item, THE System SHALL navigate to corresponding screen
7. THE System SHALL maintain state across navigation when returning to dashboard
8. THE System SHALL pass optimization data between screens using route arguments
9. THE System SHALL prevent duplicate routes on Navigation_Stack
10. WHEN User taps Android back button, THE System SHALL follow standard back navigation
11. THE System SHALL animate route transitions with 300ms duration
12. THE System SHALL use pushReplacement for onboarding-to-dashboard transition


### Requirement 14: Responsive Design

**User Story:** As a User, I want the app to look great on any device, so that I can use it on mobile, tablet, or desktop.

#### Acceptance Criteria

1. THE System SHALL define three breakpoints: mobile (<768px), tablet (768px-1023px), desktop (>=1024px)
2. WHEN screen width < 768px, THE System SHALL display bottom navigation bar
3. WHEN screen width >= 768px, THE System SHALL display top navigation menu
4. WHEN screen width >= 1024px, THE System SHALL display Analysis Complete screen with side-by-side layout (left: actions, right: preview)
5. WHEN screen width < 1024px, THE System SHALL stack Analysis Complete content vertically
6. THE System SHALL use LayoutBuilder to detect screen size
7. THE System SHALL adjust font sizes proportionally: desktop (base), tablet (0.9x), mobile (0.85x)
8. THE System SHALL adjust padding/margins: desktop (full), tablet (0.85x), mobile (0.75x)
9. THE System SHALL make dashboard optimization cards single column on mobile, two columns on tablet/desktop
10. THE System SHALL make profile screen stack vertically on mobile, use grid layout on tablet/desktop
11. THE System SHALL ensure all tap targets are minimum 48x48 logical pixels
12. THE System SHALL ensure text remains readable at all screen sizes (minimum 12sp)
13. THE System SHALL use MediaQuery to access screen dimensions
14. THE System SHALL update layout immediately when device orientation changes


### Requirement 15: Animations and Transitions

**User Story:** As a User, I want smooth animations, so that the app feels polished and professional.

#### Acceptance Criteria

1. THE System SHALL animate the score gauge fill from 0% to Match_Score over 1000ms using curved animation
2. THE System SHALL rotate status messages in Processing screen with fade in/out transitions (300ms each)
3. THE System SHALL animate circular progress indicator with continuous rotation (2000ms per rotation)
4. THE System SHALL animate linear progress bar filling smoothly over countdown duration
5. THE System SHALL animate carousel slide transitions with 400ms duration and ease-in-out curve
6. THE System SHALL scale buttons on tap with 0.98 scale factor and 100ms duration
7. THE System SHALL fade in/out Toast_Notification over 300ms
8. WHEN Toast_Notification appears, THE System SHALL display it for 4000ms then fade out
9. THE System SHALL animate zoom changes in preview pane over 300ms
10. THE System SHALL use AnimationController for score gauge animation
11. THE System SHALL use Tween for smooth numeric interpolation
12. THE System SHALL dispose all AnimationControllers in widget dispose method to prevent memory leaks
13. THE System SHALL use implicit animations (AnimatedContainer, AnimatedOpacity) where appropriate
14. THE System SHALL maintain 60fps during all animations on standard hardware


### Requirement 16: File Upload Functionality

**User Story:** As a User, I want to select resume files from my device, so that I can analyze them.

#### Acceptance Criteria

1. THE System SHALL use file_picker package for file selection
2. WHEN User taps "Choose file" button, THE System SHALL open native file picker dialog
3. THE System SHALL filter file picker to show only PDF, DOC, DOCX, and TXT files
4. WHEN User selects a file, THE System SHALL read file name and file size
5. WHEN file is PDF or DOC/DOCX, THE System SHALL attempt to extract text content
6. WHEN text extraction succeeds, THE System SHALL store extracted text for analysis
7. WHEN text extraction fails, THE System SHALL display placeholder text indicating file was uploaded
8. WHEN file size exceeds 10MB, THE System SHALL display Toast_Notification: "File too large (max 10MB)"
9. THE System SHALL display file size in KB for files < 1MB, MB for files >= 1MB
10. THE System SHALL calculate file size as: KB = bytes / 1024, MB = KB / 1024
11. THE System SHALL support drag-and-drop file upload on desktop platforms
12. THE System SHALL handle file picker cancellation gracefully (no action when User cancels)
13. THE System SHALL complete file selection and processing within 2000ms for typical files


### Requirement 17: Toast Notifications

**User Story:** As a User, I want to receive feedback for my actions, so that I know when operations complete.

#### Acceptance Criteria

1. THE System SHALL implement a Toast_Notification widget displayed at top-center of screen
2. THE System SHALL display Toast_Notification with dark background (slate-900) and white text
3. THE System SHALL include a check_circle icon in emerald color for success messages
4. WHEN Toast_Notification is triggered, THE System SHALL display it for 4000ms
5. WHEN Toast_Notification appears, THE System SHALL fade in over 300ms
6. WHEN Toast_Notification dismisses, THE System SHALL fade out over 300ms
7. THE System SHALL display Toast_Notification above all other content with z-index priority
8. THE System SHALL queue multiple Toast_Notifications if triggered rapidly (show one at a time)
9. THE System SHALL implement Toast_Notification using Overlay widget or SnackBar
10. THE System SHALL ensure Toast_Notification text is readable with minimum 14sp font size
11. THE System SHALL add subtle bounce animation on Toast_Notification appearance
12. THE System SHALL dismiss Toast_Notification if User taps it


### Requirement 18: Custom Score Gauge Painter

**User Story:** As a developer, I want to draw the circular score gauge programmatically, so that it renders crisply at any size.

#### Acceptance Criteria

1. THE System SHALL implement a Custom_Painter subclass for drawing the score gauge
2. THE System SHALL draw the gauge as two circular arcs: background track (slate-100) and progress arc (emerald-500)
3. THE System SHALL calculate arc sweep angle as: sweepAngle = (Match_Score / 100) * 2π
4. THE System SHALL start the arc at -90 degrees (top of circle) and sweep clockwise
5. THE System SHALL use stroke width of 10 logical pixels
6. THE System SHALL use StrokeCap.round for rounded arc endpoints
7. THE System SHALL draw gauge with radius of 85 logical pixels (170 total diameter)
8. THE System SHALL center the gauge within the Canvas bounds
9. THE System SHALL ensure gauge renders smoothly during animation
10. THE System SHALL implement shouldRepaint to return true when Match_Score changes
11. THE System SHALL use Path and Canvas.drawArc for rendering
12. THE System SHALL render gauge with anti-aliasing enabled


### Requirement 19: Data Models and Serialization

**User Story:** As a developer, I want strongly-typed data models, so that the code is type-safe and maintainable.

#### Acceptance Criteria

1. THE System SHALL define OptimizedBullet class with fields: role, original, optimized, highlightedPhrase
2. THE System SHALL define AnalysisResult class with fields: matchScore, feedback, keySkillsAdded, optimizedBulletPoints, proTip
3. THE System SHALL define OptimizationItem class with fields: id, role, company, matchScore, date, logo, jobDescription, resumeText, result
4. THE System SHALL implement toJson() method for each model class
5. THE System SHALL implement fromJson() factory constructor for each model class
6. THE System SHALL use json_serializable package or manual JSON serialization
7. THE System SHALL validate required fields in fromJson() constructors
8. WHEN JSON deserialization fails, THE System SHALL throw descriptive exception
9. THE System SHALL make all model fields immutable (final)
10. THE System SHALL implement copyWith() method for models that need modification
11. THE System SHALL implement equality operator (==) and hashCode for model comparison
12. THE System SHALL ensure JSON serialization roundtrips correctly (model → JSON → model produces equivalent object)


### Requirement 20: Platform-Specific Features

**User Story:** As a User, I want the app to feel native on my platform, so that it integrates seamlessly with my device.

#### Acceptance Criteria

1. WHEN running on Android, THE System SHALL use Material Design 3 components
2. WHEN running on iOS, THE System SHALL use Material Design 3 components (consistent cross-platform)
3. WHEN running on desktop (Windows/Mac/Linux), THE System SHALL display window with minimum size 800x600
4. WHEN running on desktop, THE System SHALL support window resizing
5. THE System SHALL use system font (Roboto on Android, San Francisco on iOS, system default on desktop)
6. WHEN User triggers download on mobile, THE System SHALL save PDF to device downloads folder
7. WHEN User triggers download on desktop, THE System SHALL open native save dialog
8. THE System SHALL request storage permissions on Android when needed
9. THE System SHALL handle iOS-specific permission flows for file access
10. THE System SHALL use platform-appropriate keyboard types (email, URL, text, number)
11. THE System SHALL respect system dark/light mode setting
12. WHEN device is offline, THE System SHALL gracefully degrade functionality (use cached data)
13. THE System SHALL compile successfully for: Android, iOS, Web, Windows, macOS, Linux


### Requirement 21: Text Input Validation and Character Counting

**User Story:** As a User, I want real-time feedback on my text input, so that I know when I've provided enough content.

#### Acceptance Criteria

1. THE System SHALL count characters in job description text field in real-time
2. THE System SHALL count words in job description text field in real-time
3. THE System SHALL calculate word count by splitting on whitespace and filtering empty strings
4. THE System SHALL display character count as "current / 5000 characters"
5. WHEN character count > 4500, THE System SHALL display count in red color
6. WHEN character count <= 4500, THE System SHALL display count in blue color
7. THE System SHALL display word count as "Current: X words"
8. WHEN word count < 200, THE System SHALL display warning: "AI works best with 200+ words"
9. THE System SHALL prevent text input beyond 5000 characters using maxLength property
10. THE System SHALL update counts on every text change with < 16ms delay (60fps)
11. THE System SHALL persist text input values when User navigates back and forward between steps
12. THE System SHALL trim whitespace when calculating word count


### Requirement 22: Image Loading and Caching

**User Story:** As a User, I want images to load quickly and reliably, so that the app feels fast.

#### Acceptance Criteria

1. THE System SHALL use cached_network_image package for remote image loading
2. THE System SHALL cache company logo images after first download
3. THE System SHALL display placeholder icon when logo URL is empty or null
4. THE System SHALL display loading indicator while images are downloading
5. WHEN image load fails, THE System SHALL display fallback domain icon
6. THE System SHALL set image cache duration to 7 days
7. THE System SHALL use FadeIn transition when displaying loaded images
8. THE System SHALL load onboarding images with high priority
9. THE System SHALL preload dashboard images in background after app launch
10. THE System SHALL set image fit to BoxFit.contain for logos
11. THE System SHALL respect referrerPolicy: no-referrer for Google-hosted images
12. THE System SHALL clear image cache when cache size exceeds 100MB


### Requirement 23: Accessibility Compliance

**User Story:** As a User with accessibility needs, I want the app to be usable with assistive technologies, so that I can access all features.

#### Acceptance Criteria

1. THE System SHALL provide semantic labels for all interactive elements
2. THE System SHALL ensure minimum tap target size of 48x48 logical pixels
3. THE System SHALL provide text alternatives for all images using Semantics widget
4. THE System SHALL ensure text contrast ratio meets WCAG AA standards (4.5:1 for normal text)
5. THE System SHALL support screen reader navigation (TalkBack on Android, VoiceOver on iOS)
6. THE System SHALL announce state changes to screen readers (e.g., "Loading", "Complete")
7. THE System SHALL provide semantic labels for progress indicators
8. THE System SHALL exclude decorative images from screen reader announcements
9. THE System SHALL support text scaling up to 200% without breaking layout
10. THE System SHALL provide focus indicators for keyboard navigation
11. THE System SHALL announce Toast_Notification messages to screen readers
12. THE System SHALL ensure form labels are associated with input fields


### Requirement 24: Error Handling and Edge Cases

**User Story:** As a User, I want the app to handle errors gracefully, so that I don't lose my work or encounter crashes.

#### Acceptance Criteria

1. WHEN API request fails, THE System SHALL silently use fallback mock data
2. WHEN JSON parsing fails, THE System SHALL use default values
3. WHEN Local_Storage read fails, THE System SHALL initialize with seed data
4. WHEN file picker is cancelled, THE System SHALL remain on current screen without error
5. WHEN file extraction fails, THE System SHALL proceed with placeholder text
6. WHEN image load fails, THE System SHALL display fallback icon
7. WHEN network is unavailable, THE System SHALL continue with local features
8. THE System SHALL log all errors to console for debugging
9. THE System SHALL catch and handle all exceptions to prevent app crashes
10. WHEN Match_Score is null or invalid, THE System SHALL default to 0
11. WHEN optimizedBulletPoints array is empty, THE System SHALL display message: "No optimizations available"
12. THE System SHALL validate all user inputs before processing
13. THE System SHALL implement try-catch blocks around all asynchronous operations
14. THE System SHALL ensure app remains responsive during error conditions


### Requirement 25: Performance Optimization

**User Story:** As a User, I want the app to be fast and responsive, so that I can complete tasks efficiently.

#### Acceptance Criteria

1. THE System SHALL render initial screen within 500ms of app launch on mid-range devices
2. THE System SHALL maintain 60fps during all animations and scrolling
3. THE System SHALL lazy-load optimization history (only load visible items initially)
4. THE System SHALL debounce text input handlers to prevent excessive rebuilds
5. THE System SHALL use const constructors for immutable widgets
6. THE System SHALL dispose all resources (controllers, listeners, subscriptions) in dispose methods
7. THE System SHALL avoid unnecessary widget rebuilds using keys and memoization
8. THE System SHALL compress images before uploading (if upload feature is added)
9. THE System SHALL load large lists using ListView.builder for efficient memory usage
10. THE System SHALL implement pull-to-refresh with < 100ms response time
11. THE System SHALL complete navigation transitions within 300ms
12. THE System SHALL limit concurrent API requests to 3
13. THE System SHALL use isolates for heavy computations (JSON parsing large datasets)
14. THE System SHALL achieve < 50ms frame render time on 90% of devices


---

## Testing Approach

### Property-Based Testing Candidates

The following requirements are suitable for property-based testing:

#### 1. Data Model Serialization (Requirement 19)
- **Property**: Round-trip serialization invariant
- **Test**: For all valid OptimizationItem, AnalysisResult, and OptimizedBullet objects, `fromJson(toJson(x)) == x`
- **Rationale**: Serialization/deserialization is a parser and should always roundtrip correctly
- **Generator**: Generate random valid model instances with varied field values

#### 2. Text Input Validation (Requirement 21)
- **Property**: Word count consistency
- **Test**: For all text inputs, word count equals number of non-empty strings after splitting on whitespace
- **Property**: Character count accuracy
- **Test**: For all text inputs, character count equals text.length
- **Generator**: Generate strings with varying whitespace patterns, special characters, and lengths

#### 3. Score Gauge Calculation (Requirement 18)
- **Property**: Sweep angle proportionality
- **Test**: For all scores 0-100, sweepAngle = (score / 100) * 2π, and 0 ≤ sweepAngle ≤ 2π
- **Property**: Boundary correctness
- **Test**: score=0 → sweepAngle=0, score=100 → sweepAngle=2π
- **Generator**: Generate random integers 0-100 and edge cases (-1, 101, null)

#### 4. File Size Formatting (Requirement 16)
- **Property**: Format consistency
- **Test**: For bytes < 1048576, format includes "KB"; for bytes >= 1048576, format includes "MB"
- **Property**: Calculation accuracy
- **Test**: For all byte values, formatted value matches expected calculation
- **Generator**: Generate random byte sizes from 0 to 100MB

#### 5. Navigation Stack Integrity (Requirement 13)
- **Property**: Stack consistency after operations
- **Test**: For any sequence of push/pop operations, stack depth is always >= 1
- **Property**: Route uniqueness (where applicable)
- **Test**: pushReplacement operations maintain stack size
- **Generator**: Generate sequences of navigation operations


### Integration Testing Candidates

The following requirements are better suited for integration testing with representative examples:

#### 1. API Integration (Requirement 12)
- **Rationale**: Testing external service behavior; use 2-3 scenarios (success, failure, timeout)
- **Test Cases**: Mock API with successful response, 500 error, network timeout

#### 2. Local Storage Persistence (Requirement 11)
- **Rationale**: Testing SharedPreferences behavior; deterministic operation
- **Test Cases**: Save and load optimization, handle empty storage, handle corrupted data

#### 3. Screen Navigation Flows (Requirement 13)
- **Rationale**: Testing user journeys end-to-end
- **Test Cases**: Complete onboarding flow, optimization wizard flow, profile navigation

#### 4. Responsive Layout (Requirement 14)
- **Rationale**: Testing at specific breakpoints
- **Test Cases**: Mobile (375px), Tablet (768px), Desktop (1024px)

#### 5. Animations (Requirement 15)
- **Rationale**: Testing timing and visual correctness
- **Test Cases**: Score gauge animation, carousel transitions, button scaling

#### 6. File Upload (Requirement 16)
- **Rationale**: Testing platform file picker integration
- **Test Cases**: PDF file, large file rejection, picker cancellation


---

## Non-Functional Requirements

### Performance Requirements

1. **Startup Time**: App SHALL launch to first screen within 500ms on mid-range devices
2. **Frame Rate**: App SHALL maintain 60fps during animations and scrolling
3. **Memory Usage**: App SHALL use < 150MB RAM under normal operation
4. **API Response**: App SHALL handle API responses within 30 seconds or fallback
5. **Storage Footprint**: App SHALL occupy < 50MB on device (excluding cache)

### Security Requirements

1. **Data Privacy**: App SHALL store all user data locally on device (no cloud storage)
2. **HTTPS**: App SHALL use HTTPS for all network requests
3. **Input Validation**: App SHALL validate all user inputs before processing
4. **Credentials**: App SHALL NOT store API keys or credentials in code (use environment variables)

### Maintainability Requirements

1. **Code Coverage**: Unit tests SHALL cover > 80% of business logic
2. **Documentation**: All public APIs SHALL include dartdoc comments
3. **Linting**: Code SHALL pass flutter analyze with zero warnings/errors
4. **Formatting**: Code SHALL follow dart format standards

### Compatibility Requirements

1. **Android**: Support Android 5.0 (API 21) and above
2. **iOS**: Support iOS 12.0 and above
3. **Web**: Support Chrome, Firefox, Safari (latest 2 versions)
4. **Desktop**: Support Windows 10+, macOS 10.14+, Ubuntu 18.04+

---

## Success Criteria

The Flutter conversion is successful when:

1. All 25 requirements are implemented and tested
2. Visual appearance matches React app within 5px tolerance
3. All user flows complete without errors
4. Performance metrics meet non-functional requirements
5. App passes accessibility audit with WCAG AA compliance
6. App compiles and runs on iOS, Android, and Web platforms
7. No critical or high-severity bugs in production testing

---

## Out of Scope

The following are explicitly out of scope for this conversion:

1. Backend API implementation (using existing service)
2. User authentication and authorization
3. Payment processing and subscription management
4. Email notifications
5. Advanced analytics and tracking
6. Offline mode with full functionality
7. Multi-language support (English only)
8. Dark mode (light mode only)
9. PDF generation from Flutter (using print/export)
10. Real-time collaboration features

