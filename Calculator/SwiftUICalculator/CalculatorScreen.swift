//
//  CalculatorScreen.swift
//  Calculator
//
//  Created by Ajay S on 18/12/26.
//

import SwiftUI

struct CalculatorScreen: View {

    @State private var viewModel = CalculatorViewModel()

    var body: some View {
        GeometryReader { geometry in

            let keypadHeight = min(
                geometry.size.height * 0.64,
                430
            )

            VStack(spacing: 12) {

                CalculatorDisplay(value: viewModel.displayValue)
                    .frame(
                        maxWidth: .infinity,
                        maxHeight: .infinity,
                        alignment: .bottom
                    )

                CalculatorKeypad(
                    onButtonTap: viewModel.handleButtonTap,
                    selectedOperation: viewModel.selectedOperation
                )
                .frame(height: keypadHeight)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 8)
            .frame(
                width: geometry.size.width,
                height: geometry.size.height
            )
            .background(.black)
        }
        .background(.black)
    }
}

#Preview {
    CalculatorScreen()
}
