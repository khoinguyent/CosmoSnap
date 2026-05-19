CosmoSnap: The lost constellation - Tech Stack & Cursor Setup Guide

This document contains the complete technical architecture breakdown and the exact system prompts you should use with Cursor AI to build the Flutter project.

🛠️ Part 1: Production Tech Stack Breakdown

For a lightweight, highly responsive, and easy-to-maintain codebase, we will use Flutter’s native drawing features instead of heavy 3D engines. This keeps the bundle size small and ensures smooth 60FPS performance on both older iPhones and school iPads.

Layer

Recommended Technology

Why We Selected It

Framework

Flutter (Dart)

Single codebase targets iPad, iPhone, and Android. Outstanding support for 2D graphics and fluid UI transitions.

Game & Canvas

Flutter CustomPainter API

Lightweight vector drawing engine native to Flutter. Avoids the library overhead of Flame while easily handling drag-to-connect gestures, collision boxes, and star rendering.

State Management

Riverpod (flutter_riverpod)

Highly reactive, compile-safe, and modular. Excellent for handling game levels, updating player scores, and triggering unlock animations.

Local Storage

Hive (hive_ce or isar)

Ultra-fast, lightweight NoSQL key-value database. Perfect for storing local high scores, custom cadet profiles, and unlocked constellation logs offline (no backend server needed).

Audio FX

audioplayers

Plays snappy UI sounds (star connection hums, retro chimes, and triumph themes) with minimal latency on iOS.

Animations

Flutter standard AnimationController

Native, performance-optimized vector curves. Used to animate the celestial beast outline over the stars once a constellation is solved.

📂 Part 2: Recommended Project Folder Structure

Cursor works best when we establish a clean, predictable folder structure (Feature-First Architecture) right from the start.

lib/
├── main.dart                      # App entry point & Riverpod provider scope setup
├── core/
│   ├── theme/                     # Dark space colors, Orbitron / Jakarta Sans fonts
│   ├── constants/                 # Star coordinates, levels JSON, celestial facts
│   └── audio/                     # Sound effects controller
├── models/
│   ├── constellation.dart         # Star coordinate points & correct sequence schemas
│   └── user_profile.dart          # High score, selected badge, completed levels
├── providers/
│   ├── game_state_provider.dart   # Logic for active levels, active drawing points, score
│   └── profile_provider.dart      # Manages user profile updates and achievements
└── views/
    ├── home_screen.dart           # Space base / Main menu dashboard
    ├── game_canvas_screen.dart    # Interactive drag-and-trace star gameplay screen
    ├── quiz_screen.dart           # Multiple choice "Mystery Sky" question portal
    └── profile_setup_screen.dart  # Character customizer (from our HTML prototype)


🤖 Part 3: The Cursor Prompt (How to Initialize Your Project)

To get the best results from Cursor, use Composer Mode (Cmd + I on macOS or Ctrl + I on Windows). Make sure you toggle Cursor's "Agent" mode on (if available in your model settings) so it can create and write multiple files sequentially.

Copy and paste the system prompt block below directly into the Cursor Composer window:

You are an expert Flutter Game Developer. We are initializing a mobile/tablet game called "CosmoSnap: Sky Hunters", a 2D interactive space exploration and star-connecting game built for kids aged 8-15.

Please generate and set up the project files based on this structural blueprint:

1. STATE MANAGEMENT: Use `flutter_riverpod` for clean state management.
2. DATABASE: Use `hive` for lightweight local progress storage (score, unlocked constellations, custom cadet profile).
3. RENDERING ENGINE: Use Flutter's native `CustomPainter` for the interactive space canvas (drag-to-connect stars). Do not use Flame engine.
4. SCREEN COMPATIBILITY: Ensure layouts use Relative Grid Coordinates (0.0 to 1.0) so it scales perfectly on both small iPhones and large iPads.

Please execute the following step-by-step:

STEP 1: Create the 'pubspec.yaml' configuration containing these dependencies:
  - flutter_riverpod
  - hive_flutter
  - audioplayers
  - google_fonts (for 'Orbitron' and 'Plus Jakarta Sans')
  - path_provider

STEP 2: Define 'lib/models/constellation.dart' containing:
  - StarPoint model (id, relative x double, relative y double)
  - Constellation model (id, name, list of StarPoints, correctSequence list of IDs, mythStory string, artworkAssetPath string)

STEP 3: Write 'lib/providers/game_state_provider.dart' to manage:
  - Current selected level / constellation.
  - User's active drawn lines (List of offsets/connections).
  - Validation logic: check if user connected the stars in the correct sequence.
  - Adding points (+50 Star Points on success) and updating Hive.

STEP 4: Implement 'lib/views/widgets/star_canvas_painter.dart' (The CustomPainter):
  - Draw background stars.
  - Draw target constellation stars (interactive hitboxes with 25px radius).
  - Draw active user gesture lines as they drag their finger.
  - Animate-in the constellation line art outline when successfully solved.

STEP 5: Implement the UI screens:
  - 'profile_setup_screen.dart': Character customizer matching our procedural Cadet setup (Species: human/alien/robot, adjustable skin tones, helmet toggles).
  - 'game_canvas_screen.dart': The connect-the-dots star field screen.
  - 'quiz_screen.dart': The "Mystery Sky" multiple choice mode.

Please scaffold this directory structure first, and then generate full, well-commented code files with no placeholders. Let's start!


⚡ Part 4: Step-by-Step Execution Guide

When you are ready to build, follow this developer sequence inside your terminal and Cursor:

Create your blank Flutter project:

flutter create cosmosnap
cd cosmosnap


Open the project in Cursor:

code .  # or open Cursor directly and choose the 'cosmosnap' folder


Trigger Composer:
Press Cmd + I (macOS) or Ctrl + I (Windows) to open the Composer box.

Paste the Prompt:
Paste the prompt from Part 3 into the Composer text area, press Enter, and let Cursor construct your directory framework, models, and custom painters.

eof


Summary of What Was Made:

Production-Ready Tech Stack: Handpicked technologies like CustomPainter, Riverpod, and Hive that ensure high performance and absolute cross-platform responsiveness on iPads and iPhones.

Feature-First Directory Blueprint: Organized file architectures specifically optimized for Flutter apps.

Structured Cursor Agent Prompt: A highly detailed prompt engineered to prevent typical AI code generation bottlenecks (like incomplete files or broken layouts) by enforcing relative scaling (0.0 to 1.0) and step-by-step assembly.

This structure allows you to go from code templates directly into a live working iOS/Android prototype in minutes using your AI editor!