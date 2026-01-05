import SwiftUI
import Combine

struct ContentView: View {
    
    private var moves = ["Rock 🪨", "Paper 📄", "Scissor ✂"]
    
    @State private var playedMove = Int.random(in: 0..<3)
    
    @State private var showMoves = false
    @State private var showShoot = false
    
    @State private var questionCount = 1
    @State private var score = 0
    
    @State private var showAlert = false
    @State private var showNewGameAlert = false
    
    @State private var alertMessage = ""
    
    
    func checkScore(move: String) -> Void {
        if moves[playedMove] == "Rock 🪨" && move == "Paper 📄" {
            score+=1
            alertMessage = "You Win"
        } else if moves[playedMove] == "Paper 📄" && move == "Scissor ✂" {
            score+=1
            alertMessage = "You Win"
        } else if moves[playedMove] == "Scissor ✂" && move == "Rock 🪨" {
            score+=1
            alertMessage = "You Win"
        } else if moves[playedMove] ==  move {
            alertMessage = "You Draw"
        } else {
            alertMessage = "You Lose"
        }
        showAlert = true
    }
    
    func nextQuestion() {
        showAlert = false
        if questionCount > 9 {
            showAlert = false
            showNewGameAlert = true
        } else {
            questionCount+=1
        }
        playedMove = Int.random(in: 0..<3)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.blue
                    .ignoresSafeArea()
                VStack {
                    Spacer()
                    VStack(spacing: 10) {
                        HStack(spacing: 20) {
                            ForEach(moves, id: \.self) {
                                Text($0)
                                    .font(.title)
                            }
                        }
                        Text("Shoot!")
                            .font(.title)
                    }
                    Spacer()
                    HStack(spacing: 20) {
                        ForEach(moves, id: \.self) { insert in
                            Button(insert) {
                                checkScore(move: insert)
                            }
                            .buttonSizing(.fitted)
                            .buttonStyle(.borderedProminent)
                            .tint(.red)
                        }
                    }
                    Spacer()
                    Spacer()
                    Text("Question Count: \(questionCount)")
                        .font(.title2)
                    Text("Score: \(score)")
                        .font(.title2)
                    Spacer()
                    Spacer()
                }
                .alert("Score is \(score)", isPresented: $showAlert) {
                    Button("Continue", action: nextQuestion)
                } message: {
                    Text(alertMessage)
                }
                .alert("Score is \(score), Another game?", isPresented: $showNewGameAlert) {
                    Button("Continue", action: {
                        questionCount = 1
                        score = 0
                        playedMove = Int.random(in: 0..<3)
                    })
                } message: {
                    Text("\(alertMessage) this move, Do you want to play another game?")
                }
            }
            .navigationTitle("Rock Paper Scissors")
            .navigationBarTitleDisplayMode(.inline)
        }
    
    }
}

#Preview {
    ContentView()
}
