# CLAUDE.md

This file guides Claude Code when it works in this repository.

## Instructions

@.claude/rules/general.md

Read `.claude/rules/swift.md` before you create or edit Swift code, and `.claude/rules/python.md` before you create or edit Python code.

## Project

DietRep is a personal iPhone app for weight training, cardio, rest timers, AI meal estimates, and Apple Health. Read `README.md` for the layout.

- The app is native SwiftUI for iOS 27 or later.
- The app uses no third-party libraries, except Anthropic's [Claude for Foundation Models](https://github.com/anthropics/ClaudeForFoundationModels) package.
- Records live on the device and in iCloud. The app has no backend server.
- The app calls Claude through App Attest, so the shipped app holds no API key. Only development builds, such as Simulator runs, use a developer API key.

## Public Repository

This repository is public. Never commit these:

- Personal data, such as real body weight, meals, or workout logs. Use made-up sample values in tests and previews.
- API keys, tokens, or signing certificates.

## Building

Claude Code on the web runs on Linux, which cannot build iOS apps. CI on GitHub Actions builds and tests every pull request on macOS. Read the CI result before you call a change done.

On a Mac:

- `cd Packages/DietRepKit && swift test` runs the unit tests.
- `xcodegen generate` creates `DietRep.xcodeproj` from `project.yml`. Do not commit the generated project.

## Requirements

StrictDoc manages the requirements and their verification in `docs/requirements/`.

- Add a `REQ-*` item for each new behavior, and a `TEST-*` item that names its parent requirement.
- Link each test file to its `TEST-*` items with a `@relation` marker.
- Run `strictdoc export .` to check the links. CI fails on a link to an unknown ID.
- CI publishes the HTML of each pull request to GitHub Pages under `pr-<number>/`, and links it in a comment. It removes the preview when the pull request closes.

## Coverage

CI measures the line coverage of `Packages/DietRepKit/Sources` and posts it as a comment on the pull request. Keep it at 80% or higher.
