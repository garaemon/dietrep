# DietRep

DietRep is an iPhone app that logs workouts, runs rest timers between sets,
and estimates meal calories from photos with AI. It saves the results to
Apple Health.

## Layout

- `App/`: the SwiftUI app target.
- `Packages/DietRepKit/`: the logic that does not depend on the UI or on
  Apple services, with its unit tests.
- `docs/requirements/`: the requirements and their verification, in
  [StrictDoc](https://strictdoc.readthedocs.io/) format.
- `scripts/`: helper scripts for CI.
- `project.yml`: the [XcodeGen](https://github.com/yonaskolb/XcodeGen) spec
  for the Xcode project.

## Develop

Run the unit tests:

```sh
cd Packages/DietRepKit
swift test
```

Open the app in Xcode:

```sh
brew install xcodegen
xcodegen generate
open DietRep.xcodeproj
```

Check the requirements links:

```sh
pip install strictdoc
strictdoc export .
```
