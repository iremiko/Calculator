//
//  ContentView.swift
//  Calculator
//
//  Created by Irem Arikan on 17.08.2025.
//

import SwiftUI

struct ContentView: View {
    @State private var display = "0"
    @State private var firstNumber: Double?
    @State private var currentOperation: String?
    @State private var isTypingNewNumber = false

    let buttons: [[String]] = [
        ["C", "+/-", "%", "÷"],
        ["7", "8", "9", "×"],
        ["4", "5", "6", "-"],
        ["1", "2", "3", "+"],
        ["0", ".", "="]
    ]
    
    var body: some View {
        GeometryReader { geo in
            ZStack {
                Color.black.ignoresSafeArea()
                
                VStack(spacing: 12) {
                    Spacer()
                    
                    HStack {
                        Spacer()
                        Text(display)
                            .foregroundColor(.white)
                            .font(.system(size: 70, weight: .light))
                            .padding()
                            .lineLimit(1)
                            .minimumScaleFactor(0.5)
                    }
                    
                    ForEach(buttons, id: \.self) { row in
                        HStack(spacing: 12) {
                            ForEach(row, id: \.self) { button in
                                CalculatorButton(
                                    label: button,
                                    width: buttonWidth(button, geo: geo),
                                    height: buttonHeight(geo: geo),
                                    color: buttonColor(button)
                                ) {
                                    didTap(button: button)
                                }
                            }
                        }
                    }
                }
                .padding()
            }
        }
    }
    
    func buttonWidth(_ button: String, geo: GeometryProxy) -> CGFloat {
        let totalSpacing: CGFloat = 12 * 3
        let totalWidth = geo.size.width - totalSpacing - 32
        let singleWidth = totalWidth / 4
        return button == "0" ? singleWidth * 2 + 12 : singleWidth
    }
    
    func buttonHeight(geo: GeometryProxy) -> CGFloat {
        let totalSpacing: CGFloat = 12 * 4
        let totalHeight = geo.size.height / 2
        return (totalHeight - totalSpacing) / 5
    }
    
    func buttonColor(_ button: String) -> Color {
        if ["÷", "×", "-", "+", "="].contains(button) {
            return .orange
        } else if ["C", "+/-", "%"].contains(button) {
            return Color.gray
        } else {
            return Color(.darkGray)
        }
    }
    
    func didTap(button: String) {
        switch button {
        case "0"..."9", ".":
            if isTypingNewNumber {
                display = (button == "." && display.contains(".")) ? display : display + button
            } else {
                display = (button == ".") ? "0." : button
                isTypingNewNumber = true
            }
            
        case "+", "-", "×", "÷":
            firstNumber = Double(display)
            currentOperation = button
            isTypingNewNumber = false
            
        case "=":
            if let first = firstNumber, let op = currentOperation, let second = Double(display) {
                var result: Double?
                switch op {
                case "+": result = first + second
                case "-": result = first - second
                case "×": result = first * second
                case "÷": result = second != 0 ? first / second : nil
                default: break
                }
                if let r = result {
                    if r.truncatingRemainder(dividingBy: 1) == 0 {
                        display = "\(Int(r))"
                    } else {
                        display = "\(r)"
                    }
                } else {
                    display = "Hata"
                }
                firstNumber = nil
                currentOperation = nil
                isTypingNewNumber = false
            }
            
        case "C":
            display = "0"
            firstNumber = nil
            currentOperation = nil
            isTypingNewNumber = false
            
        case "+/-":
            if let value = Double(display) {
                display = "\(value * -1)"
            }
            
        case "%":
            if let value = Double(display) {
                display = "\(value / 100)"
            }
            
        default:
            break
        }
    }
}

struct CalculatorButton: View {
    let label: String
    let width: CGFloat
    let height: CGFloat
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.system(size: 32))
                .frame(width: width, height: height)
                .background(color)
                .foregroundColor(.white)
                .cornerRadius(height / 2)
        }
    }
}

#Preview {
    ContentView()
}
