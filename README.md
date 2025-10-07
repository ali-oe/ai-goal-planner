# Ali Ötgün's Intro Course App

My name is Ali and I am studying Information Systems at TU München. I am participating at the iPraktikum.

Welcome to your project repository! To pass the intro course, you will build a unique iOS app using SwiftUI. There are no limitations on the app’s functionality—be as creative as you like. Your app must, however, satisfy the **quality attributes & external constraints** specified in the course materials.

## Local development
For your Intro Course App, you will use XcodeGen to manage your Xcode Project. 

**What is XcodeGen?** XcodeGen is a tool that automatically generates Xcode project files from a simple configuration file. Instead of manually managing complex Xcode project settings, you define your project structure in the provided `project.yml` file, and XcodeGen creates the `.xcodeproj` file for you. This makes it easier to manage your Xcode project under version control (git), and resolve any merge conflicts that arise.

**Why do we need this?** When you clone this repository, you won't find a ready-to-use `.xcodeproj` file, which you can directly open with Xcode. Instead, you'll find a `project.yml` configuration file that describes how the Xcode project should be set up. You need to generate the actual Xcode project file before you can open and work on the app in Xcode.

1. Install xcodegen
    ```bash
    brew install xcodegen
    ```
2. Generate .xcodeproj
    ```bash
    xcodegen generate
    ```
    
    After running this command, you'll see a new `.xcodeproj` file appear in your project folder. You can then double-click this file to open your project in Xcode.

Since the `xcodegen generate` command must be run when the project is cloned and whenever changes affect the project structure, you can enable Git hooks to run the command automatically after merges and pulls.

Run the following command to point `git` to the hooks:
```bash
git config core.hooksPath .githooks
```

## Submission Procedure

1. **Personal Repository**
   You have been given a personal repository on GitLab to work on your app.

2. **Issue-Based Development**

    * Follow the issue-based development process from the Git Basics and Software Engineering sessions.
    * For every task, open or update the matching GitLab **issue** (or checklist item) before writing code.
    * Inside the issue or task, press **Create branch**. Confirm that **Source branch = `main`** and let GitLab generate the feature-branch name so the branch stays linked to the issue.
    * After GitLab creates the branch, sync your local repo and check out that branch (GitLab already created it on the server, so you only need to fetch it locally):

     ```bash
     git checkout main
     git pull origin main
     git fetch origin
     git checkout <branch-name>
     ```

3. **Merge Requests (MRs)**

   * For each completed issue / task, open an **MR targeting `main`** (source: your feature branch → target: `main`).
   * Add your tutor as a reviewer and collaborate on requested changes.
   * Keep MRs focused and small where possible; ensure CI/build checks are green.
   * **Do not commit directly to `main`.** Use MRs only.
   * It is **your responsibility to press "Merge"** once the MR is approved.

**Deadline:** **2025-10-14 20:00**

**All MRs must be merged into `main` by the deadline.** The version on `main` at the deadline is considered your final submission. Your app must satisfy all required **quality attributes & external constraints**. During the first four days there are intermediate deadlines for software engineering artifacts to help you stay on track.

---

## Project Documentation

This README serves as your primary documentation. Update it as your project evolves.

### Problem Statement (max. 500 words)

As a student achieving all your goals can be quite difficult. This is because of various kinds of reasons like the goals being too big, unclear or simply not knowing how to start. 
I need an application that processes my goals and devides it into smaller chunks to make the goals more attainable. With that application I would know what to work on next to get to my goal a bit closer. 
Besides from that, I want to be able to ask my application questions about my topics and concerns how to solve that tasks.

### Requirements

#### Functional Requirements (User Stories)


- As a user, I want to check the tasks which I have done so that I can track my progress
- As a user, I want to see my progress in a bar, so that I know how far my goal is away
- As a user, I want to ask questions regarding the tasks so that I can understand everything
- As a user, I want to give the LLM a specific goal and get a list of chunked mini tasks so that I can achieve my goals more easily
- As a user, I want to reorder the tasks so that I can keep an clear order


#### Quality Attributes & External Constraints

*TODO: For each required quality attribute or constraint (e.g., HIG usability, dark mode, responsiveness, persistence, logging, error handling, responsible AI usage), add a short subsection that summarizes your solution, links to supporting evidence (file, screenshot, test, or slide), and notes any follow-up work. When documenting responsible AI usage, summarize prompts you ran, how you reviewed/adapted the output, and the guardrails (manual testing, peer review, etc.) you applied.*

* **Responsible AI usage:** *TODO — add this once you document your AI-supported work (prompt highlights, review steps, guardrails, evidence links).*
* **Other attributes / constraints:** *TODO — add concise subheadings with one-paragraph summaries and supporting links or screenshots.*

#### Glossary (Abbott’s Technique)

*TODO: Define key terms and concepts used in your project. Clarify domain-specific language or abbreviations.*

| Terms    | Definition      |
| ------------- | ------------- |
| Goal | A Goal is a specific outcome the user wants. The tasks are designed to achieve this outcome |
| Task | A Task describes what the user has to do in order to get a step closer to his goal. The tasks are created by an LLM and can be modified by the user |
| Progress | The Progress describes how much the user contributed for achieving his goal |
| Bar | A Bar is a Graphical Visualisation of the progress. It is filled up based on the percentage of the progress |
| LLM | A LLM is an model to talk to AI. LLM's are used to create the tasks |
| Order | An Order is a way to sort the tasks based on priority or doability |

#### Analysis Object Model

*TODO: Add an analysis object model diagram showing relationships between key entities in your app.*

* **Instructions:** Create with [apollon](https://apollon.ase.cit.tum.de), [draw.io](https://draw.io) or alternatives, export as an **image** and insert it directly (no links, **no SVG**).

Inserting an image in Markdown:
``` 
![Alt text](image path)
``` 

### Architecture

#### Subsystem Decomposition

*TODO: Break down your app into its main subsystems (e.g., UI layer, networking, data/persistence, domain/logic, feature modules). Describe responsibilities, main data flows, and key dependencies. A simple diagram is encouraged.*

* Subsystem A — responsibilities, key types, inbound/outbound data
* Subsystem B — ...
* ...

---

*Replace placeholders and keep this document current. It’s both your planning guide and part of your final deliverable.*

Happy coding!
