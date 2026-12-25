//
//  ContentView.swift
//  lesson_35_two_way_binding
//
//  Created by Mohammed on 25/12/2026.
//

import SwiftUI

struct ContentView: View {
    @State private var counter = 0
    @State private var isToggled  = true
    @State private var name : String = ""
    @State private var selectedColor : Color = .red
    @State private var selectedDate : Date = Date()
    @State private var stepperValue = 1
    @State private var sliderValue : Double = 50
    var body: some View {
        VStack {
            Text("press count:\(counter)")
                .font(.system(size: 28,weight: .regular))
            
            Button ("press me"){
                counter  += 1
            }
            .buttonStyle(.borderedProminent)
            Spacer()
            
            TextField("enter name here",text: $name, )
            Text ("your name is: \(name)")
            
            Spacer()
            
            Toggle("Toggle is \(isToggled ? "ON" : "OFF")", isOn: $isToggled)
            
            Spacer()
            Rectangle()
                .fill(selectedColor)
                .frame(width: 120, height: 120)
            ColorPicker("Chosse color", selection: $selectedColor)
            
            Spacer()
            
            DatePicker("Date", selection: $selectedDate)
            Text("date: \(selectedDate.formatted(date: .abbreviated, time: .shortened))")
            
            Spacer()
            
            Stepper("Stepper value \(stepperValue)", value: $stepperValue,in: 1...10)
            
            Spacer()
            
            Slider(value: $sliderValue, in:
                    
                    0...100) {
                // accessibilty label
            } minimumValueLabel: {
                
                Image(systemName: "speaker.minus")
            } maximumValueLabel: {
                Image(systemName: "speaker.plus")
            }
            Text("value : \(Int(sliderValue))")
            
            
            Spacer()
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
