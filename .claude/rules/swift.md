---
paths:
  - "**/*.swift"
---

# Swift Rules

Apply these rules when creating or editing Swift code (`*.swift`).

## Language

- Build with Swift 6 and complete strict concurrency. Fix a data-race diagnostic instead of silencing it with `@unchecked Sendable` or `nonisolated(unsafe)`.
- Prefer `struct` and `enum` over `class`. Use a class only for shared mutable state that SwiftUI or a framework requires, such as an `@Observable` model.
- Mark value types `Sendable` when they cross an actor boundary.
- Do not force-unwrap (`!`) or force-cast (`as!`) outside tests.

## Layout

- Put logic that does not need UIKit, SwiftUI, HealthKit, or the network in `Packages/DietRepKit`, so that `swift test` covers it.
- Put platform services, such as HealthKit and the Claude API client, behind a protocol. Tests use a fake that conforms to the protocol.
- Keep SwiftUI views thin. A view reads a model and calls its methods.

## Tests

- Write tests with Swift Testing (`import Testing`, `@Test`, `#expect`).
- Start every test file with a StrictDoc marker that names the test items it verifies, such as `// @relation(TEST-REST-001, scope=file)`.

## Formatting

Run `xcrun swift-format format --in-place --recursive App Packages` before you commit. CI runs `swift-format lint --strict`.
