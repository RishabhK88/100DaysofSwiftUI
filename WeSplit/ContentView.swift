import SwiftUI

struct BigBlueTitle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .font(.largeTitle)
            .foregroundColor(.blue)
    }
}

extension View {
    func bigBlueTitle() -> some View {
        modifier(BigBlueTitle())
    }
}

struct ContentView: View {
    
    var body: some View {
        Text("Hello, world!")
            .bigBlueTitle()
    }
}

#Preview {
    ContentView()
}
