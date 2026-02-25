import SwiftUI

struct StepProgressBar: View {
    let currentStep: Int
    let totalSteps: Int

    var body: some View {
        HStack(spacing: 8) {
            ForEach(0..<totalSteps, id: \.self) { step in
                Capsule()
                    .fill(step <= currentStep ? Color(Constants.Colors.gold) : Color(Constants.Colors.backgroundSecondary))
                    .frame(height: 4)
            }
        }
        .padding(.horizontal)
    }
}
