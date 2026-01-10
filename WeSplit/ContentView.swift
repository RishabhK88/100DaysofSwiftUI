import SwiftUI

struct ContentView: View {
    
//    @State private var animationAmount = 1.0
    
    //For Explicit
    @State private var animationAmount = 0.0
    
    var body: some View {
        // Implicit Animations
//        Button("Tap Me") {
////            animationAmount += 1
//        }
//        .padding(50)
//        .background(.red)
//        .foregroundStyle(.white)
//        .clipShape(.circle)
////        .scaleEffect(animationAmount)
////        .blur(radius: (animationAmount - 1) * 3)
////        .animation(.default, value: animationAmount)
////        .animation(.linear, value: animationAmount)
////        .animation(.spring(duration: 1, bounce: 0.9), value: animationAmount)
////        .animation(.easeInOut(duration: 2).delay(1), value: animationAmount)
////        .animation(.easeInOut(duration: 1).repeatCount(3, autoreverses: true), value: animationAmount)
////        .animation(.easeInOut(duration: 1).repeatForever(autoreverses: true), value: animationAmount)
//        .overlay(
//            Circle()
//                .stroke(.red)
//                .scaleEffect(animationAmount)
//                .opacity(2-animationAmount)
//                .animation(Animation.easeInOut(duration: 1).repeatForever(autoreverses: false), value: animationAmount)
//        )
//        .onAppear {
//            animationAmount = 2
//        }
        
        
        // Animating Bindings
//        VStack {
//            Stepper("Scale amount", value: $animationAmount.animation(), in: 1...10)
//            Spacer()
//            Button("Tap Me") {
//                animationAmount += 1
//            }
//            .padding(40)
//            .background(.red)
//            .foregroundStyle(.white)
//            .clipShape(.circle)
//            .scaleEffect(animationAmount)
//        }
        
        
        // Explicit Animations
        Button("Tap Me") {
            withAnimation(.spring(duration: 1, bounce: 0.5)) {
                animationAmount += 360
            }
        }
        .padding(50)
        .background(.red)
        .foregroundStyle(.white)
        .clipShape(.circle)
        .rotation3DEffect(.degrees(animationAmount), axis: (x: 0, y: 1, z: 0))

    }
}

#Preview {
    ContentView()
}
