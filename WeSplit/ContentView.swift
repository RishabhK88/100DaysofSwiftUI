import SwiftUI

struct ContentView: View {
    @State private var usedWords = [String]()
    @State private var rootWord = ""
    @State private var newWord = ""
    
    @State private var errorTitle = ""
    @State private var errorMessage = ""
    @State private var showingError = false
    
    @State private var score = 0
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    TextField("Enter your word", text: $newWord)
                        .textInputAutocapitalization(.never)
                }
                
                Section {
                    ForEach(usedWords, id: \.self) { word in
                        HStack {
                            Image(systemName: "\(word.count).circle")
                            Text(word)
                        }
                    }
                }
            }
            .navigationTitle(rootWord)
            .toolbar {
                Button("Start Game", action: startGame)
            }
            .onSubmit(addNewWord)
            .onAppear(perform: startGame)
            .alert(errorTitle, isPresented: $showingError) {
            } message: {
                Text(errorMessage)
            }
            
            Text("Score: \(score)")
                .font(.headline)
        }
    }
    
    func addNewWord() {
        let lowerword = newWord.lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
        if(lowerword.isEmpty) {
            return
        }
        
        guard isShort(word: lowerword) else {
            wordError(title: "Word too small", message: "Enter more than 3 letters")
            return
        }
        
        guard isOriginalWord(word: lowerword) else {
            wordError(title: "Word same as question word", message: "Don't cheat")
            return
        }
        
        guard isOriginal(word: lowerword) else {
            wordError(title: "Word used already", message: "Be more original")
            return
        }

        guard isPossible(word: lowerword) else {
            wordError(title: "Word not possible", message: "You can't spell that word from '\(rootWord)'!")
            return
        }

        guard isReal(word: lowerword) else {
            wordError(title: "Word not recognized", message: "You can't just make them up, you know!")
            return
        }
        
        withAnimation {
            usedWords.insert(lowerword, at: 0)
        }
        score += lowerword.count
        newWord = ""
    }
    
    func startGame() {
        guard let fileURL = Bundle.main.url(forResource: "start", withExtension: "txt") else { fatalError("Could not find start.txt") }
        guard let randomWords = try? String(contentsOf: fileURL, encoding: .utf8) else { fatalError("Could not read start.txt")
        }
        let wordArray = randomWords.components(separatedBy: "\n")
        guard let finalWord = wordArray.randomElement() else {fatalError("No words found in start.txt")}
        rootWord = finalWord
        score = 0
    }
    
    func isOriginal(word: String) -> Bool {
        usedWords.contains(word) == false
    }
    
    func isPossible(word: String) -> Bool {
        var tempWord = rootWord
        
        for letter in word {
            if let pos = tempWord.firstIndex(of: letter) {
                tempWord.remove(at: pos)
            } else {
                return false
            }
        }
        
        return true
    }
    
    func isReal(word: String) -> Bool {
        let checker = UITextChecker()
        let range = NSRange(location: 0, length: word.utf16.count)
        let misspelledRange = checker.rangeOfMisspelledWord(in: word, range: range, startingAt: 0, wrap: false, language: "en")
        
        return misspelledRange.location == NSNotFound
    }
    
    func isShort(word: String) -> Bool {
        return word.count >= 3
    }
    
    func isOriginalWord(word: String) -> Bool {
        return word != rootWord
    }
    
    func wordError(title: String, message: String) {
        errorTitle = title
        errorMessage = message
        showingError = true
    }
}

#Preview {
    ContentView()
}
