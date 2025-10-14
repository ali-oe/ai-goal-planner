# Ali Ötgün's Intro Course App

My name is Ali and I am studying Information Systems at TU München. I am participating at the iPraktikum.

## Project Documentation

### Problem Statement (max. 500 words)

As a student achieving all your goals can be quite difficult. This is because of various kinds of reasons like the goals being too big, unclear or simply not knowing how to start. 
I need an application that processes my goals and devides it into smaller chunks to make the goals more attainable. With that application I would know what to work on next to get to my goal a bit closer. 
Besides from that, I want to be able to ask my application questions about my topics and concerns how to solve that tasks.

### Requirements

#### Functional Requirements (User Stories)


- As a user, I want to check the tasks which I have done so that I can track my progress
- As a user, I want to see a loading screen while generating tasks, so that I know that the app is working
- As a user, I want to check off tasks, so that I know which tasks I have already done
- As a user, I want to give the LLM a specific goal and get a list of chunked mini tasks so that I can achieve my goals more easily
- As a user, I want to add tasks so that I can keep track how to achieve my goal

#### Quality Attributes & External Constraints

Responsible AI usage: I used AI to explain me Swift Features that I was not aware of <img src="images/Chat1.png" alt="ChatGPT Beispiel 1" width="300"/>. Furthermore I used AI to discuss my further steps and which steps make sense in regard of my goals (![ChatGPT Beispiel 2](images/Chat2.png)). Apart from that I used AI to explain why my code did not work and explain my mistake so that I can avoid doing them in the future (![ChatGPT Beispiel 3](images/Chat3.png))

HIG usability: I used Standard SwiftUI patterns like NavigationStack, List, Form and clear toolbar actions (plus/gear) and SF Symbols for affordance. Evidence: GoalsView or basically an other view

Dark Mode: My app was compatible with Dark Mode from the set go ![App in Darkmode](images/DarkMode.png)

Responsiveness: My app uses async/wait (Network.swift) to perform the API Requests. Furthermore the UI responds to changes in variables because of @State or @Observable (e.g. SettingsManager)

Persistence: I used SwiftData to persist my data by using Environment Injections like @Environment(\.modelContext). Furthermore I created relationships between my classes so that everything stays connected (f.e. Task - Goal)

Logging: I used Option 2 to create a Logger via environment injection. I logged specific actions like clicking on a button etc. in the different views (f.e. in GoalsView)

Error handling: I used Swift functionalities like guard to ensure the correctness of my code. So in case an error happens guard ensures that a message is communicated and the process is shut down


#### Glossary (Abbott’s Technique)

| Terms    | Definition      |
| ------------- | ------------- |
| Goal | A Goal is a specific outcome the user wants. The tasks are designed to achieve this outcome |
| Task | A Task describes what the user has to do in order to get a step closer to his goal. The tasks are created by an LLM         and can be modified by the user |
| LLM | A LLM is an model to talk to AI. LLM's are used to create the tasks |

#### Analysis Object Model

![UML-Diagram](images/UML.png)


### Architecture
The app uses a SwiftUI architecture with SwiftData for persistent goals and tasks.
Global states like Settings, Network, and Logging are provided via environment injection.
Views focus on presentation, while logic and data management are handled in separate classes like Network and Goal
This way the design stays clean, reactive, and scalable.


#### Subsystem Decomposition

![Subsystem Composition](images/Composition.png)

* Subsystem AIListServer — API Calls to LLM
* Subsystem AIListApp — create Goals, Tasks

---


Happy coding!
