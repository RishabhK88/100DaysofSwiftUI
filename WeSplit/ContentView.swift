import SwiftUI

//CAN USE THESE INBUILT IOS FUNCTIONALITY FOR UNIT CONVERSION
//let degrees = Measurement(value: 180, unit: UnitAngle.degrees)
//let radians = degrees.converted(to: .radians)

struct ContentView: View {
    @State private var inputNumber: Int = 0
    @State private var inputUnit: String = "Seconds"
    @State private var outputUnit: String = "Seconds"
    
    private let allowedUnits = ["Seconds", "Minutes", "Hours", "Days"]
    
    private var result: Double {
        var secondValue: Int {
            switch inputUnit {
                case "Seconds": return inputNumber
                case "Minutes": return inputNumber*60
                case "Hours": return inputNumber*60*60
                case "Days": return inputNumber*60*60*24
                default: return 0
            }
        }
        switch outputUnit {
            case "Seconds": return Double(secondValue)
            case "Minutes": return Double(secondValue)/60
            case "Hours": return Double(secondValue)/3600
            case "Days": return Double(secondValue)/86400
            default: return 0
        }
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Input") {
                    TextField("Input Number", value: $inputNumber, format: .number)
                }
                Section("Input Unit") {
                    Picker("Input Unit", selection: $inputUnit) {
                        ForEach(allowedUnits, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                Section("Output Unit") {
                    Picker("Output Unit", selection: $outputUnit) {
                        ForEach(allowedUnits, id: \.self) {
                            Text($0)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                Section("Converted Value") {
                    Text(result, format: .number.precision(.fractionLength(4)))
                }
            }
            .navigationTitle("Unit Converstion")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    ContentView()
}
