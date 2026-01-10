import SwiftUI

struct ContentView: View {
    
    @State private var countries = ["Estonia", "France", "Germany", "Ireland", "Italy", "Nigeria", "Poland", "Spain", "UK", "Ukraine", "US"].shuffled()
    @State private var correctAnswer = Int.random(in: 0..<2)
    @State private var showingScore = false
    @State private var scoreTitle = ""
    @State private var score = 0
    @State private var alertMessage = ""
    @State private var questionCount = 1
    
    @State private var flagRot = 0.0
    @State private var rotatingFlag: Int? = nil
    
    struct FlagImage: View {
        var imageName: String
    
        var body: some View {
            Image(imageName)
                .clipShape(.capsule)
                .shadow(radius: 5)
        }
    }
    
    var body: some View {
        ZStack {
            RadialGradient(stops: [
                .init(color: Color(red: 0.1, green: 0.2, blue: 0.45), location: 0.3),
                .init(color: Color(red: 0.76, green: 0.15, blue: 0.26), location: 0.3),
            ], center: .top, startRadius: 200, endRadius: 400)
                .ignoresSafeArea()
            VStack {
                Spacer()
                Text("Guess the Flag")
                    .font(.largeTitle.weight(.bold))
                    .foregroundStyle(.white)
                VStack(spacing: 15) {
                    if(questionCount>8) {
                        Button("Replay?") {
                            questionCount = 0
                            score = 0
                            askQuestion()
                        }
                            .buttonStyle(.borderedProminent)
                    } else {
                        VStack {
                            Text("Tap the flag of")
                                .foregroundStyle(.secondary)
                                .font(.subheadline.weight(.heavy))
                            Text(countries[correctAnswer])
                                .font(.largeTitle.weight(.semibold))
                        }
                        
                        ForEach(0..<2) { number in
                            Button {
                                flagTapped(number)
                            } label: {
                                FlagImage(imageName: countries[number])
                            }
                            .rotation3DEffect(.degrees(rotatingFlag == number ? flagRot : 0), axis: (x: 0, y: 1, z: 0))
                            .opacity(rotatingFlag == nil
                                     ? 1
                                     : (rotatingFlag == number ? 1 : 0.25))
                            .animation(.easeIn(duration: 1.0), value: rotatingFlag)
                        }
                    }
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 20)
                .background(.regularMaterial)
                .clipShape(.rect(cornerRadius: 20))
                .alert(scoreTitle, isPresented: $showingScore) {
                    Button("Continue", action: askQuestion)
                } message: {
                    Text(alertMessage)
                }
                Spacer()
                Spacer()
                Text("Score: \(score)")
                    .foregroundStyle(.white)
                    .font(.title.bold())
                Spacer()
            }
            .padding()
        }
    }
    
    func flagTapped(_ number: Int) {
        rotatingFlag = number
        withAnimation(.linear(duration: 1.0)) {
            flagRot += 360
        }
        if number == correctAnswer {
                scoreTitle = "Correct"
                alertMessage = "Your score is \(score + 1)"
                score += 1
                showingScore = true
            } else {
                scoreTitle = "Wrong"
                alertMessage = """
                Your score is \(score)
                That's the flag of \(countries[number])
                """
                showingScore = true
            }
    }
    
    func askQuestion() {
        questionCount+=1
        countries.shuffle()
        correctAnswer = Int.random(in: 0..<2)
        withAnimation(nil) {
            rotatingFlag = nil
            flagRot = 0
        }
    }
}

#Preview {
    ContentView()
}
