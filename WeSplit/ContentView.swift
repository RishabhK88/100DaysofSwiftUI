import CoreML
import SwiftUI

struct ContentView: View {
    
    static var defaultWakeTime: Date {
        var components = DateComponents()
        components.hour = 7
        components.minute = 0
        return Calendar.current.date(from: components) ?? .now
    }
    
    @State private var wakeUp = defaultWakeTime
    @State private var sleepAmount = 8.0
    @State private var coffeeAmount = 1
    
    var calculatedBedtime : Date {
        do {
            let config = MLModelConfiguration()
            let model = try SleepCalculator(configuration: config)
            
            let components = Calendar.current.dateComponents([.hour, .minute], from: wakeUp)
            let hour = (components.hour ?? 0) * 60 * 60
            let minute = (components.minute ?? 0) * 60
            
            let prediction = try model.prediction(
                wake: Double(hour + minute),
                estimatedSleep: sleepAmount,
                coffee: Double(coffeeAmount)
            )
            
            return wakeUp - prediction.actualSleep
            
        } catch {
            return wakeUp
        }
    }
    
    @State private var alertTitle = ""
    @State private var alertMessage = ""
    @State private var alertShown = false
    
    
    var body: some View {
        NavigationStack {
            Form {
                Section("When do you want to wake up?") {
                    DatePicker("Please Enter a Time", selection: $wakeUp, displayedComponents: .hourAndMinute)
                        .labelsHidden()
                }
                
                Section("Desired amount of sleep") {
                    
                    Stepper("\(sleepAmount.formatted()) hours", value: $sleepAmount, in: 4...12, step: 0.25)
                }
                
                Section("Daily coffee intake") {
                    // To handle pluralization
                    Picker(selection: $coffeeAmount, label: Text("")) {
                        ForEach(1...10, id: \.self) {
                            Text("^[\($0) \("cup")](inflect: true)")
                        }
                    }
                    .pickerStyle(.wheel)
                }
                
                Section {
                    Text("You should sleep by \(calculatedBedtime.formatted(date: .omitted, time: .shortened))")
                }
                
            }
            .navigationTitle("Better")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                Button("Calculate Bedtime") {
                    calculateBedtime()
                }
            }
            .alert("\(alertTitle)", isPresented: $alertShown) {
                Button("OK") {
                    
                }
            } message: {
                Text(alertMessage)
            }
        }
    }
    
    func calculateBedtime() {
        do {
            let config = MLModelConfiguration()
            let model = try SleepCalculator(configuration: config)
            
            let components = Calendar.current.dateComponents([.hour, .minute], from: wakeUp)
            let hour = (components.hour ?? 0) * 60 * 60
            let minute = (components.minute ?? 0) * 60
            
            let prediction = try model.prediction(wake: Double(hour+minute), estimatedSleep: sleepAmount, coffee: Double(coffeeAmount))
            
            let sleepTime = wakeUp - prediction.actualSleep
            
            alertTitle = "Estimated Sleep Time via Better Rest"
            alertMessage = "You should sleep by \(sleepTime.formatted(date: .omitted, time: .shortened))"
            alertShown = true
            
            
        } catch {
            alertTitle = "Error"
            alertMessage = "Error Generating your Prediction"
            alertShown = true
        }
    }
}

#Preview {
    ContentView()
}
