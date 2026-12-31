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
    @State var animationTrigger1 = false // best score
    @State var animationTrigger2 = false // normal score
    @State var animationTrigger3 = false // stratagem
    @State var isDoneAnimating1 = true
    @State var isDoneAnimating2 = true
    @State var isDoneAnimating3 = true
    
    var body: some View {
        VStack {
            // Upper half of the screen
            VStack {
                HStack{
                    Text("Best Score")
                    Text("\(highScore)")
                        .rotation3DEffect(isDoneAnimating1 ? .degrees(360) : .degrees(0),axis: (1, 0, 0))
                        .onChange(of: animationTrigger1){
                            isDoneAnimating1 = false // set to the beggining "false" state right away
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.2)){
                                isDoneAnimating1 = true
                            }
                        }
                }
                .font(.title)
                .padding()
                HStack{
                    Text(" Score")
                    Text("\(correctinaerow)")
                        .rotation3DEffect(isDoneAnimating2 ? .degrees(360) : .degrees(0),axis: (1, 0, 0))
                        .onChange(of: animationTrigger2){
                            isDoneAnimating2 = false // set to the beggining "false" state right away
                            withAnimation(.spring(response: 0.3, dampingFraction: 0.2)){
                                isDoneAnimating2 = true
                            }
                        }
                }
                .font(.title2)
                Spacer()
                Spacer()
            }
            
            // Center?
            VStack {
                strataDisplay(
                    stratacall: randomStrategem,
                    userInput: uInput
                )
                //.animation(.default, value: animationTrigger)
                .scaleEffect(isDoneAnimating3 ? 1.0 : 0.6) // animate to 1.0
                .onChange(of: animationTrigger3){
                    isDoneAnimating3 = false // set to the beggining "false" state right away
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.4)){
                        isDoneAnimating3 = true
                    }
                }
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
            animationTrigger2.toggle()
        }
        else if(!correctInput) {
            randomStrategem = StrataBase.randomElement()!
            uInput = ""
            correctinaerow = 0
            animationTrigger2.toggle()
            animationTrigger3.toggle()
        }
        if (correctinaerow > highScore){
            highScore = correctinaerow
            animationTrigger1.toggle()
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
