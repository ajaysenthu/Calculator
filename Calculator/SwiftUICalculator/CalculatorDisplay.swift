//
//  CalculatorDisplay.swift
//  Calculator
//
//  Created by Ajay S on 18/12/26.
//

import SwiftUI

struct CalculatorDisplay: View {

    let value: String

    var body: some View {
        Text(value)
            .font(.system(size: 76, weight: .light))
            .foregroundStyle(.white)
            .lineLimit(1)
            .minimumScaleFactor(0.35)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .trailing)
    }
}
