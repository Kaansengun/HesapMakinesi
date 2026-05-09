//
//  CalculatorOperation.swift
//  HesapMakinesi
//
//  Created by Kaan Şengün on 1.05.2026.
//

import Foundation

enum CalculatorOperation {
    case add
    case subtract
    case multiply
    case divide
    case none // Default situation
    
    func apply(_ a: Double, _ b: Double) -> Double {
        switch self {
        case .add:
            return a + b
        case .subtract:
            return a - b
        case .multiply:
            return a * b
        case .divide:
            return b != 0 ? a / b : 0
        case .none:
            return b
        }
    }
}
