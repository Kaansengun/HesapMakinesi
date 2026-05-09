//
//  ViewController.swift
//  HesapMakinesi
//
//  Created by Kaan Şengün on 30.04.2026.
//

import UIKit

class ViewController: UIViewController {


    @IBOutlet weak var resultLabel: UILabel!
    
    // Properties
    private var currentNumber: Double = 0
    private var previousNumber: Double = 0
    private var currentOperation: CalculatorOperation = .none
    private var isTypingNumber: Bool = false // Is the user currently entering a number?
    private var entryText: String = ""
    private var awaitingSecondOperand: Bool = false
    private var operationLinePrefix: String = ""
    
    
    @IBAction func numberTapped(_ sender: UIButton) {
        guard let input = inputText(for: sender) else { return }
        
        if input == ",", entryText.contains(",") {
            return
        }
        
        if isTypingNumber {
            entryText += input
        } else {
            entryText = input
            isTypingNumber = true
        }
        
        if awaitingSecondOperand {
            resultLabel.text = "\(operationLinePrefix) \(entryText)"
        } else {
            resultLabel.text = entryText
        }
        
        if let number = Double(entryText.replacingOccurrences(of: ",", with: ".")) {
            currentNumber = number
        }
    }
    
    @IBAction func operatorTapped(_ sender: UIButton) {
        guard let operation = operation(for: sender) else { return }

        // Save the current number and selected operation
        previousNumber = currentNumber
        currentOperation = operation
        operationLinePrefix = "\(resultText(for: previousNumber)) \(operation.symbol)"
        awaitingSecondOperand = true
        entryText = ""
        isTypingNumber = false
        resultLabel.text = operationLinePrefix
    }
    
    
    @IBAction func equalsTapped(_ sender: UIButton) {
        guard currentOperation != .none else { return }
        
        if currentOperation == .divide, currentNumber == 0 {
            resultLabel.text = previousNumber == 0 ? "Indeterminate" : "Undefined"
            resetOperationState()
            return
        }
        
        if currentOperation == .modulo, currentNumber == 0 {
            resultLabel.text = "Undefined"
            resetOperationState()
            return
        }
        
        let result: Double
        if currentOperation == .modulo, previousNumber < currentNumber {
            result = previousNumber
        } else{
            result = calculateResult()
        }
        
        displayResult(result)
        
        // Update state after calculation
        currentNumber = result
        resetOperationState()
    }
    
    @IBAction func clearTapped(_ sender: UIButton) {
        currentNumber = 0
        previousNumber = 0
        currentOperation = .none
        isTypingNumber = false
        awaitingSecondOperand = false
        operationLinePrefix = ""
        entryText = ""
        resultLabel.text = "0"
    }
    
    @IBAction func signTapped(_ sender: UIButton) {
        currentNumber = -currentNumber
        entryText = resultText(for: currentNumber)
        if awaitingSecondOperand {
            resultLabel.text = "\(operationLinePrefix) \(entryText)"
        } else {
            resultLabel.text = entryText
        }
    }
    
    @IBAction func percentTapped(_ sender: UIButton) {
        previousNumber = currentNumber
        currentOperation = .modulo
        operationLinePrefix = "\(resultText(for: previousNumber)) \(CalculatorOperation.modulo.symbol)"
        awaitingSecondOperand = true
        entryText = ""
        isTypingNumber = false
        resultLabel.text = operationLinePrefix
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        configureCalculatorResultLabel()
    }

    // In long results, the text shrinks to fit on the screen
    private func configureCalculatorResultLabel() {
        resultLabel.numberOfLines = 1
        resultLabel.textAlignment = .right
        resultLabel.lineBreakMode = .byClipping
        resultLabel.adjustsFontSizeToFitWidth = true
        resultLabel.minimumScaleFactor = 0.4
        resultLabel.clipsToBounds = true
    }
    
    // Helpers
    private func inputText(for button: UIButton) -> String? {
        if button.tag == 15 {
            return ","
        }
        
        if (0...9).contains(button.tag) {
            return String(button.tag)
        }
        
        return nil
    }

    private func operation(for button: UIButton) -> CalculatorOperation? {
        CalculatorOperation.from(tag: button.tag)
    }

    private func calculateResult() -> Double {
        currentOperation.apply(previousNumber, currentNumber)
    }

    private func resetOperationState() {
        currentOperation = .none
        isTypingNumber = false
        awaitingSecondOperand = false
        operationLinePrefix = ""
        entryText = ""
    }

    // The Result label displays the Double value in the Turkish format (decimal point, 0.1)
    private func stringForDoubleDisplay(_ value: Double) -> String {
        let formatter = NumberFormatter()
        formatter.locale = Locale(identifier: "tr_TR")
        formatter.numberStyle = .decimal
        formatter.usesGroupingSeparator = false
        formatter.minimumFractionDigits = 0
        formatter.maximumFractionDigits = 10

        if let text = formatter.string(from: NSNumber(value: value)) {
            return text
        }

        return String(value).replacingOccurrences(of: ".", with: ",")
    }

    private func resultText(for value: Double) -> String {
        if value.truncatingRemainder(dividingBy: 1) == 0 {
            return String(Int(value))
        }

        return stringForDoubleDisplay(value)
    }

    private func displayResult(_ value: Double) {
        resultLabel.text = resultText(for: value)
    }
}
