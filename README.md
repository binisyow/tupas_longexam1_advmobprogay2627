This Flutter Facebook-style application uses DummyJSON for authentication, posts, comments, likes, profile data, infinite scrolling, saved sessions, settings, and light/dark mode.

## Long Exam Discussion: Models -> Services -> Screens Interaction

In this application, Models, Services, and Screens work together in a continuous cycle:

1. **Screens trigger requests:** Screens such as `SigninScreen`, `NewsFeedScreen`, `ProfileScreen`, and `DetailScreen` handle user interaction and call the appropriate service instead of making network requests directly.
2. **Services handle API communication:** `UserService` manages DummyJSON authentication and saved sessions, `PostService` loads newsfeed and profile posts, and `CommentService` loads comments. Services also convert API JSON responses into typed model objects.
3. **Models provide structured data:** `User`, `Post`, and `Comment` define the data used by the application. Their `fromJson()` constructors safely map API responses into Dart objects.
4. **Screens render the results:** Screens use Flutter widgets such as `FutureBuilder`, `ListView.builder`, and `setState()` to display users, posts, comments, loading states, errors, and updated like counts.

In summary, Screens manage user input and presentation, Services manage backend communication and local storage, and Models provide the structured data shared be
ween them.
