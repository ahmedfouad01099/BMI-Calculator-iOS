//
//  CalculatorBrain.swift
//  BMI Calculator
//
//  Created by Ahmed Fouad on 27/08/2025.
//  Copyright © 2025 Angela Yu. All rights reserved.
//

import UIKit

struct CalculatorBrain {
    var bmi: BMI?
    mutating func calculateBMI(height: Float, weight: Float) {
        let bmiValue = weight / pow(height, 2)
        if(bmiValue < 18.5) {
            bmi = BMI(value: bmiValue, advice: "Need to gain weight!", color: UIColor.blue)
        } else if(bmiValue < 25) {
            bmi = BMI(value: bmiValue, advice: "Good weight!", color: UIColor.green)
        } else {
            bmi = BMI(value: bmiValue, advice: "Need to lose weight!", color: UIColor.red)
        }
        
    }
    
    func getBMIValue() -> String {
        return String(format: "%.1f", bmi?.value ?? "0.0")
    }
    
    func getAdvice() -> String {
        return bmi?.advice ?? "No Advice"
    }
    
    func getColor() -> UIColor {
        return bmi?.color ?? UIColor.white
    }
}
