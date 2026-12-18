//
//  CalculatorViewModel.swift
//  Calculator
//
//  Created by Ajay S on 18/12/26.
//

import SwiftUI
import Observation

@Observable
@MainActor
final class CalculatorViewModel {

    private let engine = CalculatorEngine()

    private(set) var displayValue = "0"
    private(set) var selectedOperation: CalculatorEngine.Operation?
    private(set) var errorMessage: String?

    func handleButtonTap(_ title: String) {

        if let digit = Int(title), title.count == 1 {
            engine.inputDigit(digit)
            updateState()
            return
        }

        switch title {

        case ".":
            engine.inputDecimal()

        case "AC":
            engine.clear()

        case "+":
            engine.perform(.add)

        case "−":
            engine.perform(.subtract)

        case "×":
            engine.perform(.multiply)

        case "÷":
            engine.perform(.divide)

        case "=":
            engine.calculateResult()

        case "+/−":
            engine.toggleSign()

        case "%":
            engine.applyPercentage()

        default:
            break
        }

        updateState()
    }

    private func updateState() {
        displayValue = engine.displayValue
        selectedOperation = engine.selectedOperation
        errorMessage = engine.errorMessage
    }
}
