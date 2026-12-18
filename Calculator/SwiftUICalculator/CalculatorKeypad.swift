//
//  CalculatorKeypad.swift
//  Calculator
//
//  Created by Ajay S on 18/12/26.
//

import SwiftUI

struct CalculatorKeypad: View {

    let onButtonTap: (String) -> Void
    let selectedOperation: CalculatorEngine.Operation?

    private let buttonRows: [[String]] = [
        ["AC", "+/−", "%", "÷"],
        ["7", "8", "9", "×"],
        ["4", "5", "6", "−"],
        ["1", "2", "3", "+"]
    ]

    private let spacing: CGFloat = 10

    private func isSelected(_ title: String) -> Bool {
        switch (title, selectedOperation) {
        case ("+", .add),
             ("−", .subtract),
             ("×", .multiply),
             ("÷", .divide):
            return true

        default:
            return false
        }
    }

    var body: some View {
        GeometryReader { geometry in

            let buttonHeight = (
                geometry.size.height - spacing * 4
            ) / 5

            Grid(
                horizontalSpacing: spacing,
                verticalSpacing: spacing
            ) {

                ForEach(buttonRows, id: \.self) { row in

                    GridRow {
                        ForEach(row, id: \.self) { title in

                            CalculatorKeyButton(
                                title: title,
                                isSelected: isSelected(title)
                            ) {
                                onButtonTap(title)
                            }
                            .frame(height: buttonHeight)
                        }
                    }
                }

                GridRow {

                    CalculatorKeyButton(
                        title: "0",
                        isWide: true
                    ) {
                        onButtonTap("0")
                    }
                    .frame(height: buttonHeight)
                    .gridCellColumns(2)

                    CalculatorKeyButton(title: ".") {
                        onButtonTap(".")
                    }
                    .frame(height: buttonHeight)

                    CalculatorKeyButton(title: "=") {
                        onButtonTap("=")
                    }
                    .frame(height: buttonHeight)
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}
