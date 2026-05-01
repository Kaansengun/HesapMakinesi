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
    
    
    @IBAction func numberTapped(_ sender: UIButton) {
        
        guard let buttonText = sender.titleLabel?.text else {   return } // early exit
            
            if isTypingNumber {
                // Add the new number to the end
                if let currentText = resultLabel.text {
                    resultLabel.text = currentText + buttonText
                }
            } else {
                // Reset the label and enter the number
                resultLabel.text = buttonText
                isTypingNumber = true
            }
            
            // Converting the text in Label to a Double and store it in currentNumber
            if let text = resultLabel.text, let number = Double(text.replacingOccurrences(of: ",", with: ".")) {
                currentNumber = number
            }
        
    }
    
    @IBAction func operatorTapped(_ sender: UIButton) {
        
        guard let symbol = sender.titleLabel?.text else { return }
            
            // Save the current number to previousNumber
            previousNumber = currentNumber
            
            // Assign the appropriate enum case based on the button text
            switch symbol {
            case "+":
                currentOperation = .add
            case "−":
                currentOperation = .subtract
            case "×":
                currentOperation = .multiply
            case "÷":
                currentOperation = .divide
            default:
                currentOperation = .none
            }
            
            // Get ready for the next number
            isTypingNumber = false
    }
    
    
    @IBAction func equalsTapped(_ sender: UIButton) {
        // Calculate the apply function on the enum
            let result = currentOperation.apply(previousNumber, currentNumber)
            
            // Show result
            displayResult(result)
            
            // Calculation complete, reset the state
            currentOperation = .none
            isTypingNumber = false
    }
    
    @IBAction func clearTapped(_ sender: UIButton) {
        currentNumber = 0
        previousNumber = 0
        currentOperation = .none
        isTypingNumber = false
        resultLabel.text = "0"
    }
    
    
    @IBAction func signTapped(_ sender: UIButton) {
        currentNumber = -currentNumber
        displayResult(currentNumber)
    }
    
    
    @IBAction func percentTapped(_ sender: UIButton) {
        currentNumber = currentNumber / 100
        displayResult(currentNumber)
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        // Do any additional setup after loading the view
    }
    
    
    // Helpers
    private func displayResult(_ value: Double) {
        if value.truncatingRemainder(dividingBy: 1) == 0 {
            // Tam sayı (örn: 5.0) → "5" olarak göster
            resultLabel.text = String(Int(value))
        } else {
            // Ondalıklı sayı (örn: 5.25) → "5.25" olarak göster
            resultLabel.text = String(value)
        }
    }


}

