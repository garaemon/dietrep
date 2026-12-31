import SwiftUI

/// The five tabs from the design canvas. Each tab is a placeholder until its feature lands.
struct RootTabView: View {
    var body: some View {
        TabView {
            Tab("Today", systemImage: "house") {
                PlaceholderView(title: "Today")
            }
            Tab("Training", systemImage: "dumbbell") {
                PlaceholderView(title: "Training")
            }
            Tab("Meals", systemImage: "camera") {
                PlaceholderView(title: "Meals")
            }
            Tab("Trends", systemImage: "chart.line.uptrend.xyaxis") {
                PlaceholderView(title: "Trends")
            }
            Tab("Coach", systemImage: "bubble.left") {
                PlaceholderView(title: "Coach")
            }
        }
    }
}

private struct PlaceholderView: View {
    let title: String

    var body: some View {
        NavigationStack {
            Text(title)
                .navigationTitle(title)
        }
    }
}

#Preview {
    RootTabView()
}
