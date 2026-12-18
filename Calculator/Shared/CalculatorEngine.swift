//
//  CalculatorEngine.swift
//  Calculator
//
//  Created by Ajay S on 16/12/26.
//

import Foundation

final class CalculatorEngine {

    // MARK: - Types

    enum Operation: Equatable {
        case add
        case subtract
        case multiply
        case divide
    }

    enum CalculationError: Error {
        case divisionByZero
    }

    // MARK: - State

    private(set) var displayValue = "0"
    private(set) var selectedOperation: Operation?
    private(set) var errorMessage: String?

    private var storedValue: Double?
    private var pendingOperation: Operation?
    private var isEnteringNewNumber = true

    // Used for repeated equals operations.
    private var repeatOperation: Operation?
    private var repeatOperand: Double?

    // MARK: - Input

    func inputDigit(_ digit: Int) {
        guard (0...9).contains(digit) else { return }

        if errorMessage != nil {
            clear()
        }

        if isEnteringNewNumber {
            repeatOperation = nil
            repeatOperand = nil

            displayValue = String(digit)
            isEnteringNewNumber = false
        } else if displayValue == "0" {
            displayValue = String(digit)
        } else {
            displayValue += String(digit)
        }
    }

    func inputDecimal() {
        if errorMessage != nil {
            clear()
        }

        guard !displayValue.contains(".") else { return }

        if isEnteringNewNumber {
            repeatOperation = nil
            repeatOperand = nil

            displayValue = "0."
            isEnteringNewNumber = false
        } else {
            displayValue += "."
        }
    }

    // MARK: - Operations

    func perform(_ operation: Operation) {
        guard errorMessage == nil else { return }

        repeatOperation = nil
        repeatOperand = nil

        let currentValue = Double(displayValue) ?? 0

        if let storedValue,
           let pendingOperation,
           !isEnteringNewNumber {

            let result = calculate(
                storedValue,
                currentValue,
                pendingOperation
            )

            switch result {
            case .success(let value):
                self.storedValue = value
                displayValue = format(value)

            case .failure(let error):
                handleError(error)
                return
            }

        } else if self.storedValue == nil {
            storedValue = currentValue
        }

        pendingOperation = operation
        selectedOperation = operation
        isEnteringNewNumber = true
    }

    func calculateResult() {
        guard errorMessage == nil else { return }

        let currentValue = Double(displayValue) ?? 0

        if let storedValue, let pendingOperation {

            let result = calculate(
                storedValue,
                currentValue,
                pendingOperation
            )

            switch result {
            case .success(let value):
                displayValue = format(value)

                repeatOperation = pendingOperation
                repeatOperand = currentValue

                self.storedValue = nil
                self.pendingOperation = nil
                selectedOperation = nil
                isEnteringNewNumber = true

            case .failure(let error):
                handleError(error)
            }

            return
        }

        // Support repeated equals.
        if let repeatOperation, let repeatOperand {
            let result = calculate(
                currentValue,
                repeatOperand,
                repeatOperation
            )

            switch result {
            case .success(let value):
                displayValue = format(value)
                isEnteringNewNumber = true

            case .failure(let error):
                handleError(error)
            }
        }
    }

    // MARK: - Calculation

    private func calculate(
        _ lhs: Double,
        _ rhs: Double,
        _ operation: Operation
    ) -> Result<Double, CalculationError> {

        switch operation {
        case .add:
            return .success(lhs + rhs)

        case .subtract:
            return .success(lhs - rhs)

        case .multiply:
            return .success(lhs * rhs)

        case .divide:
            guard rhs != 0 else {
                return .failure(.divisionByZero)
            }

            return .success(lhs / rhs)
        }
    }

    // MARK: - Error Handling

    private func handleError(_ error: CalculationError) {
        switch error {
        case .divisionByZero:
            displayValue = "Error"
            errorMessage = "Cannot divide by zero"
        }

        storedValue = nil
        pendingOperation = nil
        selectedOperation = nil
        repeatOperation = nil
        repeatOperand = nil
        isEnteringNewNumber = true
    }

    // MARK: - Number Formatting

    private func format(_ value: Double) -> String {
        guard value.isFinite else {
            return "Error"
        }

        // Avoid displaying negative zero.
        if abs(value) < 0.000000001 {
            return "0"
        }

        let formatter = NumberFormatter()
        formatter.numberStyle = .decimal
        formatter.maximumFractionDigits = 8
        formatter.minimumFractionDigits = 0
        formatter.usesGroupingSeparator = false
        formatter.locale = Locale(identifier: "en_US_POSIX")

        return formatter.string(from: NSNumber(value: value)) ?? "0"
    }

    // MARK: - Calculator Functions

    func clear() {
        displayValue = "0"
        storedValue = nil
        pendingOperation = nil
        selectedOperation = nil
        errorMessage = nil
        repeatOperation = nil
        repeatOperand = nil
        isEnteringNewNumber = true
    }

    func toggleSign() {
        guard errorMessage == nil else { return }
        guard let value = Double(displayValue) else { return }
        guard value != 0 else { return }

        displayValue = format(-value)
    }

    func applyPercentage() {
        guard errorMessage == nil else { return }
        guard let currentValue = Double(displayValue) else { return }

        let result: Double

        switch pendingOperation {
        case .add, .subtract:
            let baseValue = storedValue ?? 0
            result = baseValue * currentValue / 100

        case .multiply, .divide, nil:
            result = currentValue / 100
        }

        displayValue = format(result)
    }
}

