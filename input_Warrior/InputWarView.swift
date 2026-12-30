//
//  InputWarView.swift
//  input_Warrior
//
//  Created by Kenny Luchau on 4/9/24.
//

import SwiftUI

struct InputWarView: View {
    let Stratagems = StrataBase
    @State var randomStrategem = StrataBase.randomElement()!
    @State var uInput = ""
    @State var correctInput = false
    @State var correctinaerow = 0
    
    var body: some View {
        VStack {
            // Upper half of the screen
            VStack {
                Text(" Score \(correctinaerow)")
                    .font(.title)
                Spacer()

                Spacer()
            }
            
            // Center?
            VStack {
                strataDisplay(stratacall: randomStrategem)
                HStack{
                    Text(convertToArrows(uInput))
                        .padding()
                        .font(.title2)
                        .frame(height: 20)
                }
                .background(Color.yellow)
            }
            
            // Lower half of the screen
            VStack {
                Spacer()
                
                HStack {
                    Spacer()
                    // Up Arrow
                    NumberButton(number: "1", buttonAction: {
                        uInput += "1"
                        updateCorrectness()
                    })
                    Spacer()
                }
                
                HStack {
                    Spacer()
                    // Left Arrow
                    NumberButton(number: "3", buttonAction: {
                        uInput += "3"
                        updateCorrectness()
                    })
                    Spacer()
                    // Right Arrow
                    NumberButton(number: "4", buttonAction: {
                        uInput += "4"
                        updateCorrectness()
                    })
                    Spacer()
                }
                
                HStack {
                    Spacer()
                    // Down Arrow
                    NumberButton(number: "2", buttonAction: {
                        uInput += "2"
                        updateCorrectness()
                    })
                    Spacer()
                }
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    func updateCorrectness() {
        correctInput = randomStrategem.input.hasPrefix(uInput)
        if (randomStrategem.input == uInput)
        {
            randomStrategem = StrataBase.randomElement()!
            uInput = ""
            correctinaerow += 1
        }
        else if(!correctInput) {
            randomStrategem = StrataBase.randomElement()!
            uInput = ""
            correctinaerow = 0
        }
    }
}

func convertToArrows(_ input: String) -> String {
    return input.map { character in
        switch character {
        case "1": return "↑"
        case "2": return "↓"
        case "3": return "←"
        case "4": return "→"
        default: return "?"
        }
    }.joined(separator: " ")
}

struct NumberButton: View {
    let number: String
    let buttonAction: () -> Void
    
    var body: some View {
        Button(action: buttonAction) {
            Text(convertToArrows(number))
                .font(.title)
                .foregroundColor(.white)
        }
        .frame(width: 50, height: 50)
        .background(Color.yellow)
        .cornerRadius(10)
    }
}

struct strataDisplay: View {
    let stratacall: Stratagem
    var body: some View {
        VStack(alignment: .center, spacing: 25) {
            Text("\(stratacall.title)")
                .font(.largeTitle)
            Text("\(convertToArrows(stratacall.input))")
                .font(.title)
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        InputWarView()
    }
}
