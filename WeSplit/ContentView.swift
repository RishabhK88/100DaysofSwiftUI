import SwiftUI

struct ContentView: View {
    
    @State private var showingAlert = false
    
    var body: some View {
//        HStack(alignment: .bottom, spacing: 20) {
//            Text("Hello")
//            Text("World")
//        }
        
//        VStack() {
//            Spacer()
//            Spacer()
//            Text("First")
//            Text("Second")
//            Text("Third")
//            Spacer()
//        }
        
//        ZStack() {
//            Text("First")
//            Text("Second")
//
//        }
        
//        ZStack {
//            Color.red
////                .frame(width: 100, height: 100)
//                .frame(minWidth: 200, maxWidth: .infinity, maxHeight: 200)
//            Color(red: 1, green: 0.8, blue: 0)
//            VStack() {
//                HStack() {
//                    Text("1")
//                    Text("2")
//                    Text("3")
//                }
//                HStack {
//                    Text("1")
//                    Text("2")
//                    Text("3")
//                }
//                HStack {
//                    Text("1")
//                    Text("2")
//                    Text("3")
//                }
//            }
//        }
//        .ignoresSafeArea()
////       .background(.red)
        
//        ZStack {
//            VStack(spacing:0) {
//                Color.red
//                Color.blue
//            }
//            
//            Text("Content")
//                .foregroundStyle(.secondary)
//                .padding(50)
//                .background(.ultraThinMaterial)
//        }
        
//        ZStack {
////            LinearGradient(colors: [.white, .black], startPoint: .top, endPoint: .bottom)
////            LinearGradient(stops: [.init(color: .white, location: 0.45), .init(color: .black, location: 0.55)], startPoint: .top, endPoint: .bottom)
////            RadialGradient(colors: [.blue, .black], center: .center, startRadius: 20, endRadius: 200)
////            AngularGradient(colors: [.red, .yellow, .green, .blue, .purple, .red], center: .center)
//            Text("Hello, World")
//                .frame(maxWidth: .infinity, maxHeight: .infinity)
//                .foregroundStyle(.white)
//                .background(.red.gradient)
//        }
        
//        Button("Delete", role: .destructive, action: executeDelete)
//            .buttonStyle(.borderedProminent)
//            .tint(.mint)
        
        Button {
            print("Button was tapped")
        } label: {
            Text("Tap Me")
                .padding()
                .foregroundStyle(.white)
                .background(.red)
        }
        
        Button {
            print("Edit was tapped")
        } label: {
            Image(systemName: "pencil")
        }
        
        Button {
            showingAlert = true
        } label: {
            Label("Edit", systemImage: "pencil")
                .padding()
                .foregroundStyle(.white)
                .background(.red)
        }
        .alert("Important message", isPresented: $showingAlert) {
            Button("OK") {
                
            }
        } message: {
            Text("This is important too!")
        }
    }
    
    func executeDelete() {
        print("Delete")
    }
    
    
}

#Preview {
    ContentView()
}
