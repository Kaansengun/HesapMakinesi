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
    case modulo
    case none // Default situation

    var symbol: String {
        switch self {
        case .add:
            return "+"
        case .subtract:
            return "-"
        case .multiply:
            return "x"
        case .divide:
            return "÷"
        case .modulo:
            return "%"
        case .none:
            return ""
        }
    }

    static func from(tag: Int) -> CalculatorOperation? {
        switch tag {
        case 13:
            return .add
        case 12:
            return .subtract
        case 11:
            return .multiply
        case 10:
            return .divide
        default:
            return nil
        }
    }
    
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
        case .modulo:
            return b != 0 ? a.truncatingRemainder(dividingBy: b) : 0
        case .none:
            return b
        }
    }
}
