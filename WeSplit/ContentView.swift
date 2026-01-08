import SwiftUI

struct ContentView: View {
    var body: some View {
        let people = ["Rish", "Sar"]
        if var fileURL = Bundle.main.url(forResource: "sone-file", withExtension: ".txt") {
            // found file
            if let fileContents = try? String(contentsOf: fileURL) {
                //file loaded
            }
        }
        
        let word = "swift"
        let checker = UITextChecker()
        let range = NSRange(location: 0, length: word.utf16.count)
        let mispelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en")
        let allGood = mispelledRange.location == NSNotFound
        
//        List {
//            Section("Static") {
//                Text("Hello, World")
//                Text("Hello, World")
//                Text("Hello, World")
//            }
//            
//            Section("Dynamic") {
//                ForEach(0..<5) {
//                    Text("Dynamic View \($0)")
//                }
//            }
//        }
//        .listStyle(.grouped)
        
//        List(0..<5) {
//            Text("Dynamic row \($0)")
//        }
        
        List(people, id: \.self) { person in
            Text(person)
        }
        Text("\(allGood)")
        
    }
}

#Preview {
    ContentView()
}
