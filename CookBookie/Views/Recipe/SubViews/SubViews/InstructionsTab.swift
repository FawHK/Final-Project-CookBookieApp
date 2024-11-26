//
//  InstructionsTab.swift
//  CookBookie
//
//  Created by Fawwaz Hajj Khalid on 25.11.24.
//

import SwiftUI

struct InstructionsTab: View {
    let instructions: String?
    let analyzedInstructions: [AnalyzedInstruction]?
    
    var body: some View {
        ScrollView(showsIndicators: false) {
            VStack {
                if let analyzedInstructions = analyzedInstructions, !analyzedInstructions.isEmpty {
                    ForEach(analyzedInstructions, id: \.name) { instruction in
                        if let steps = instruction.steps, !steps.isEmpty {
                            ForEach(steps) { step in
                                VStack(alignment: .leading, spacing: 8) {
                                    if let stepNumber = step.number {
                                        Text("Step \(stepNumber)")
                                            .font(.custom(CustomFont.clashSemiBold, size: Values.minimumTextSize + 2))
                                    }
                                    if let stepDescription = step.step {
                                        Text(stepDescription)
                                            .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                                            .padding(.bottom)
                                    }
                                }
                                .frame(maxWidth: .infinity, alignment: .leading)
                            }
                        }
                    }
                } else if let instructions = instructions {
                    Text(instructions)
                        .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                } else {
                    Text("No instructions available")
                        .font(.custom(CustomFont.clashMedium, size: Values.minimumTextSize))
                }
            }
            .foregroundColor(.white)
            .padding(.top)
            .padding(.horizontal)
        }
    }
}
