import SwiftUI

struct BetDescriptionView: View {
    @EnvironmentObject var betsVM: BetsViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color(Constants.Colors.backgroundPrimary)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                StepProgressBar(currentStep: 0, totalSteps: 4)
                    .padding(.top, 8)

                VStack(alignment: .leading, spacing: 8) {
                    Text("What's the bet?")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color(Constants.Colors.textPrimary))

                    Text("Be specific. \u{201C}Go to the gym\u{201D} is weak. \u{201C}Run 5K three times\u{201D} hits different.")
                        .foregroundStyle(.secondary)
                        .font(.subheadline)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                // Multi-line text editor
                TextEditor(text: $betsVM.newBetDescription)
                    .scrollContentBackground(.hidden)
                    .foregroundStyle(Color(Constants.Colors.textPrimary))
                    .padding()
                    .frame(minHeight: 120)
                    .background(Color(Constants.Colors.backgroundSecondary))
                    .cornerRadius(12)
                    .overlay(alignment: .topLeading) {
                        if betsVM.newBetDescription.isEmpty {
                            Text("e.g. Run 5K three times this week")
                                .foregroundStyle(.gray)
                                .padding(.horizontal, 20)
                                .padding(.top, 24)
                                .allowsHitTesting(false)
                        }
                    }

                HStack {
                    Spacer()
                    Text("\(betsVM.newBetDescription.count)/\(Constants.Bet.descriptionMaxLength)")
                        .font(.caption)
                        .foregroundStyle(
                            betsVM.newBetDescription.count > Constants.Bet.descriptionMaxLength
                                ? Color(Constants.Colors.red)
                                : .secondary
                        )
                }

                Spacer()

                NavigationLink(destination: ChallengerPickerView().environmentObject(betsVM)) {
                    Text("Next")
                        .font(.headline)
                        .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(betsVM.newBetDescription.isEmpty ? Color.gray : Color(Constants.Colors.gold))
                        .cornerRadius(14)
                }
                .disabled(betsVM.newBetDescription.isEmpty)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button {
                    betsVM.resetCreationFlow()
                    dismiss()
                } label: {
                    Text("Cancel")
                        .foregroundStyle(Color(Constants.Colors.textPrimary))
                }
            }
        }
    }
}
