//
//  CalculatorViewController.swift
//  Calculator
//
//  Created by Ajay S on 14/12/26.
//

import UIKit

final class CalculatorViewController: UIViewController {

    // MARK: - Properties

    private let mainStack = UIStackView()
    private let calculator = CalculatorEngine()

    private var operatorButtons: [String: UIButton] = [:]

    // MARK: - UI Components

    private let displayLabel: UILabel = {
        let label = UILabel()
        label.text = "0"
        label.textColor = .white
        label.font = .systemFont(ofSize: 76, weight: .light)
        label.textAlignment = .right
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.5
        label.numberOfLines = 1
        return label
    }()

    private let buttonRows: [[String]] = [
        ["AC", "+/−", "%", "÷"],
        ["7", "8", "9", "×"],
        ["4", "5", "6", "−"],
        ["1", "2", "3", "+"],
        ["0", ".", "="]
    ]

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .black

        setupButtons()
        setupDisplay()
    }
    
    // MARK: - Setup

    private func setupDisplay() {
        view.addSubview(displayLabel)

        displayLabel.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            displayLabel.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 24
            ),
            displayLabel.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -24
            ),
            displayLabel.bottomAnchor.constraint(
                equalTo: mainStack.topAnchor,
                constant: -24
            ),
            displayLabel.heightAnchor.constraint(
                greaterThanOrEqualToConstant: 60
            ),
            displayLabel.topAnchor.constraint(
                greaterThanOrEqualTo: view.safeAreaLayoutGuide.topAnchor,
                constant: 24
            )
        ])
    }
    
    private func setupButtons() {
        mainStack.axis = .vertical
        mainStack.spacing = 12
        mainStack.distribution = .fillEqually

        view.addSubview(mainStack)
        mainStack.translatesAutoresizingMaskIntoConstraints = false

        NSLayoutConstraint.activate([
            mainStack.leadingAnchor.constraint(
                equalTo: view.leadingAnchor,
                constant: 20
            ),
            mainStack.trailingAnchor.constraint(
                equalTo: view.trailingAnchor,
                constant: -20
            ),
            mainStack.bottomAnchor.constraint(
                equalTo: view.safeAreaLayoutGuide.bottomAnchor,
                constant: -16
            ),
            mainStack.heightAnchor.constraint(
                equalTo: mainStack.widthAnchor,
                multiplier: 5.0 / 4.0,
                constant: -3
            )
        ])

        for (rowIndex, titles) in buttonRows.enumerated() {
            let rowStack = UIStackView()
            rowStack.axis = .horizontal
            rowStack.spacing = 12
            rowStack.distribution = .fillEqually

            for title in titles {
                let button = createButton(title: title)
                rowStack.addArrangedSubview(button)
            }

            mainStack.addArrangedSubview(rowStack)

            if rowIndex == 4 {
                rowStack.distribution = .fill

                let zeroButton = rowStack.arrangedSubviews[0]
                let decimalButton = rowStack.arrangedSubviews[1]
                let equalsButton = rowStack.arrangedSubviews[2]

                NSLayoutConstraint.activate([
                    zeroButton.widthAnchor.constraint(
                        equalTo: decimalButton.widthAnchor,
                        multiplier: 2,
                        constant: 12
                    ),
                    decimalButton.widthAnchor.constraint(
                        equalTo: equalsButton.widthAnchor
                    )
                ])
            }
        }
    }

    // MARK: - Button Creation

    private func createButton(title: String) -> UIButton {

        let button = CalculatorButton(type: .system)

        button.setTitle(title, for: .normal)

        button.titleLabel?.font = .systemFont(
            ofSize: 28,
            weight: .medium
        )

        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = buttonColor(for: title)

        button.addTarget(
            self,
            action: #selector(buttonTapped(_:)),
            for: .touchUpInside
        )

        if ["+", "−", "×", "÷"].contains(title) {
            operatorButtons[title] = button
        }

        return button
    }

    private func buttonColor(for title: String) -> UIColor {

        switch title {
        case "AC", "+/−", "%":
            return UIColor(white: 0.65, alpha: 1)

        case "÷", "×", "−", "+", "=":
            return .systemOrange

        default:
            return UIColor(white: 0.22, alpha: 1)
        }
    }

    // MARK: - Operator Appearance

    private func updateOperatorAppearance() {

        let selectedSymbol: String?

        switch calculator.selectedOperation {
        case .add:
            selectedSymbol = "+"
        case .subtract:
            selectedSymbol = "−"
        case .multiply:
            selectedSymbol = "×"
        case .divide:
            selectedSymbol = "÷"
        case nil:
            selectedSymbol = nil
        }

        for (symbol, button) in operatorButtons {

            let isSelected = symbol == selectedSymbol

            button.backgroundColor = isSelected
                ? .white
                : .systemOrange

            button.setTitleColor(
                isSelected ? .systemOrange : .white,
                for: .normal
            )
        }
    }

    // MARK: - Actions

    @objc private func buttonTapped(_ sender: UIButton) {

        guard let title = sender.title(for: .normal) else {
            return
        }

        if let digit = Int(title), title.count == 1 {
            calculator.inputDigit(digit)
        } else {

            switch title {

            case ".":
                calculator.inputDecimal()

            case "+":
                calculator.perform(.add)

            case "−":
                calculator.perform(.subtract)

            case "×":
                calculator.perform(.multiply)

            case "÷":
                calculator.perform(.divide)

            case "=":
                calculator.calculateResult()

            case "+/−":
                calculator.toggleSign()

            case "%":
                calculator.applyPercentage()

            case "AC":
                calculator.clear()

            default:
                break
            }
        }

        displayLabel.text = calculator.displayValue
        updateOperatorAppearance()
    }
}

private final class CalculatorButton: UIButton {

    override func layoutSubviews() {
        super.layoutSubviews()

        layer.cornerRadius = bounds.height / 2
        clipsToBounds = true
    }
}
