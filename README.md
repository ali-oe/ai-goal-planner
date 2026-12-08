# AI Goal Planner (AIList)

An iOS app that turns big, vague goals into small, concrete tasks. You type a goal such as "Run a marathon", the app asks an LLM to break it down into a short checklist, and you tick tasks off as you make progress.

Built solo in the iPraktikum Intro Course at the Technical University of Munich (October 2025).

<img src="images/DarkMode.png" alt="AI Goal Planner in Dark Mode" width="300"/>

## Features

- Create goals and let an LLM generate three short, actionable tasks for each one
- Detects nonsense input and tells the user instead of producing random tasks
- Add, edit and check off tasks yourself; completed goals can be hidden
- Loading state while tasks are generated, confetti when a goal is done
- Full Dark Mode support

## Tech stack

- **Swift, SwiftUI** with `NavigationStack`, `List`, `Form` and SF Symbols
- **SwiftData** for persistence, with a cascading one-to-many relationship between `Goal` and `Tasks`
- **async/await** networking against an OpenAI-compatible chat completions API (`Network.swift`)
- **Observation** (`@Observable`) and SwiftUI environment injection for shared state, networking and logging
- **os.Logger** for structured logging, typed `NetworkError` handling with user-facing messages
- **XcodeGen** (`project.yml`), SwiftLint, Swift Package Manager (Swift Collections, ConfettiSwiftUI)

## Architecture

Views only handle presentation. Data lives in SwiftData models (`Goal`, `Tasks`), and the LLM communication sits in a separate `Network` class that is injected through the SwiftUI environment. The system is split into two subsystems: the app itself (goals and tasks) and the LLM API it calls.

<img src="images/UML.png" alt="Analysis object model" width="500"/>

<img src="images/Composition.png" alt="Subsystem decomposition" width="500"/>

## Running the app

1. Install [XcodeGen](https://github.com/yonaskolb/XcodeGen) and run `xcodegen` in the project root.
2. Open `AIList.xcodeproj` in Xcode (iOS 18 or later).
3. Add your API key in `AIList/AIListApp.swift` (`Network(apiKey: "...")`) and, if needed, change `baseURL` and `model` in `AIList/Models/Network.swift` to any OpenAI-compatible endpoint. The original version used the LLM server provided by the course. Do not commit your key.
4. Build and run on a simulator or device.
