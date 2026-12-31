import DietRepKit
import SwiftUI

@main
struct DietRepApp: App {
    var body: some Scene {
        WindowGroup {
            Text(DietRepKit.makeVersionLabel())
        }
    }
}
