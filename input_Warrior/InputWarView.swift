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
    @State var highScore = 0
    
    var body: some View {
        VStack {
            // Upper half of the screen
            VStack {
                Text("Best Score \(highScore)")
                Text(" Score \(correctinaerow)")
                    .font(.title)
                Spacer()
                Spacer()
            }
            
            // Center?
            VStack {
                strataDisplay(
                    stratacall: randomStrategem,
                    userInput: uInput
                )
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
        if (correctinaerow > highScore){
            highScore = correctinaerow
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
    let userInput: String

    var body: some View {
        VStack(alignment: .center, spacing: 25) {
            Text(stratacall.title)
                .font(.largeTitle)

            HStack(spacing: 10) {
                ForEach(Array(stratacall.input.enumerated()), id: \.offset) { index, character in

                    Text(convertToArrows(String(character)))
                        .font(.title)
                        .foregroundColor(
                            index < userInput.count ? .green : .primary
                        )
                }
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        InputWarView()
    }
}
