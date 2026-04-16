# Serena - Immersive Session + Reflection

Serena is a premium, minimal meditation and focus app built with Flutter. It helps users find their "Shanti" (Peace) through immersive ambient sessions, deep breathing exercises, and mindful journaling.

## Output Video Of Serena App Attched in a Git Repositories Name As Serena.mp4 & drive Link Video Output - https://drive.google.com/drive/folders/1gSOUXmtQOg4q_q-P-i-y_2Q101iFjSiI?usp=sharing
 

## Features

- **Ambience Library**: Explore 6 curated sounds with search and tag filtering (Focus, Calm, Sleep, Reset).
- **Immersive Session Player**:
  - High-quality audio playback with continuous looping.
  - Interactive breathing animation to guide cycles of inhalation and exhalation.
  - Session timer synchronized with library durations.
- **Mini Player**: Persistent control bar that allows navigating the app while a session remains active.
- **Mindful Journaling**: Post-session reflection prompts with mood selection and multiline notes.
- **Reflection History**: Chronological log of past sessions and journal entries with detailed views.
- **Persistence**: All journal entries and app states are persisted locally using Hive.
- **App Lifecycle Handling**: Audio and session timer pause/resume intelligently when the app moves to background/foreground.

## Architecture

This project follows **Feature-first Clean Architecture** principles to ensure high scalability, isolation of concerns, and easy maintainability.

### Folder Structure
Each module is organized by feature, containing its own layers:
- `lib/core`: Shared resources including the "Shanti" design system (theme, colors, typography) and reusable global widgets.
- `lib/features/{feature_name}`:
  - `data/`: Contains **Repositories** (implementations) and **Data Sources** (Hive box interactions, local JSON parsing).
  - `domain/`: Contains **Entities** and **Models** (using Freezed for immutability).
  - `presentation/`:
    - `providers/`: **Controllers** (Riverpod Notifiers) that manage UI state and business logic.
    - `screens/` & `widgets/`: The **UI Layer** reacting to state changes.

### State Management
- **Riverpod (Functional)**: Chosen for its compile-time safety and lack of dependency on the BuildContext. It acts as both the dependency injection (DI) container and the state management engine.
- **Logic Isolation**: All business logic is kept inside `Notifiers` (Controllers), keeping UI widgets lean and purely declarative.

### Data Flow (Repository → Controller → UI)
The application follows a unidirectional data flow:
1.  **Repository**: Acts as the single source of truth for data. It abstracts the underlying storage (Hive) or external sources.
2.  **Controller (Provider)**: A Riverpod provider watches the repository. When the UI triggers an action (e.g., "save journal"), the controller calls the repository, waits for success, and then updates the `State`.
3.  **UI**: Widgets use `ref.watch()` to listen to controllers. When the state changes, only the relevant widgets rebuild instantly.

## Packages Used & Rationale

| Package | Why it was chosen |
|---------|-------------------|
| `flutter_riverpod` | Robust state management that eliminates "ProviderNotFoundException" and simplifies DI. |
| `hive_flutter` | Blazing fast local NoSQL storage. Chosen over SQLite for its speed and zero-boilerplate setup. |
| `just_audio` | Industry-standard audio library. Essential for the "Immersive Session" feel with seamless looping. |
| `google_fonts` | Quick access to the premium **Outfit** font without manually managing font files. |
| `freezed` | Generates immutable data classes and union types, preventing bugs related to mutable state. |
| `intl` | Handles complex date formatting for the session history log. |
| `path_provider` | Required for locating secure local storage paths across Android/iOS. |

## How to Run

1.  **Environment Setup**: Ensure you have Flutter installed (`flutter doctor`).
2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Generate Code**: This project uses `build_runner` for Riverpod and Freezed models:
    ```bash
    dart run build_runner build --delete-conflicting-outputs
    ```
4.  **Run the app**:
    ```bash
    flutter run
    ```

## Tradeoffs & Future Improvements

### Current Tradeoffs
- **Static Assets**: To keep the initial build simple for the assignment, high-res images and audio are bundled as assets. In a real-world app, these would be streamed from a CDN with local caching.
- **Local Persistence Only**: Currently uses Hive for all data. While fast, it doesn't support cross-device sync.

### What I would improve with 2 more days:
1.  **Gamification (Streaks)**: Implement a "Daily Calm" streak system to encourage user retention.
2.  **Advanced Visuals**: Add custom GLSL Shaders or Rive animations for the breathing exercises to create a more "living" UI.
3.  **Cloud Sync**: Integrate Firebase Auth and Firestore to allow users to access their reflection logs from any device.
4.  **Spatial Audio**: Replace the standard loops with 8D/Spatial audio tracks for deeper immersion.

---
*Developed as part of the ArvyaX Flutter Developer Interview Assignment.*
