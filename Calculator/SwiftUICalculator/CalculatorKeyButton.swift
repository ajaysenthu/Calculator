//
//  CalculatorButton.swift
//  Calculator
//
//  Created by Ajay S on 18/12/26.
//

import SwiftUI

struct CalculatorKeyButton: View {

    let title: String
    var isWide: Bool = false
    var isSelected: Bool = false

    let action: () -> Void

    private var backgroundColor: Color {
        if isSelected {
            return .white
        }

        switch title {
        case "AC", "+/−", "%":
            return Color(white: 0.65)

        case "÷", "×", "−", "+", "=":
            return .orange

        default:
            return Color(white: 0.22)
        }
    }

    private var foregroundColor: Color {
        if isSelected {
            return .orange
        }

        if ["AC", "+/−", "%"].contains(title) {
            return .black
        }

        return .white
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.system(size: 28, weight: .medium))
                .foregroundStyle(foregroundColor)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background {
                    if isWide {
                        Capsule()
                            .fill(backgroundColor)
                    } else {
                        Circle()
                            .fill(backgroundColor)
                    }
                }
        }
        .buttonStyle(.plain)
    }
}
