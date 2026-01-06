import SwiftUI

struct ContentView: View {
    
    @State private var sleepAmount = 8.0
    @State private var wakeUp = Date.now
    
    static var defaultWakeTime: Date {
        let components = Calendar.current.dateComponents([.hour, .minute], from: .now)
        _ = components.hour ?? 0
        _ = components.minute ?? 0
        let date = Calendar.current.date(from: components) ?? .now
        return date
    }
    
    
    var body: some View {
        Stepper("\(sleepAmount.formatted()) hours", value: $sleepAmount, in: 4...12, step: 0.25)
        DatePicker("Please enter a date", selection: $wakeUp, in: Date.now...)
            .labelsHidden()
        
        Text(Date.now, format: .dateTime.day().month().year())
        Text(Date.now.formatted(date: .long, time: .shortened))

        
        
    }
}

#Preview {
    ContentView()
}
