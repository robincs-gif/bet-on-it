import SwiftUI

struct AmountPickerView: View {
    @EnvironmentObject var betsVM: BetsViewModel
    @State private var showCustomAmount = false
    @State private var customAmountText = ""

    var body: some View {
        ZStack {
            Color(Constants.Colors.backgroundPrimary)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                StepProgressBar(currentStep: 2, totalSteps: 4)
                    .padding(.top, 8)

                VStack(alignment: .leading, spacing: 8) {
                    Text("What\u{2019}s at stake?")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color(Constants.Colors.textPrimary))

                    Text("No skin in the game, no win in the end. Choose wisely.")
                        .foregroundStyle(.secondary)
                        .font(.subheadline)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                // Amount display
                VStack(spacing: 4) {
                    Text(betsVM.newBetAmountCents.dollarsFormatted)
                        .font(.system(size: 64, weight: .bold))
                        .foregroundStyle(Color(Constants.Colors.gold))

                    Text("CURRENT STAKE")
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                        .tracking(1.5)
                }

                // Preset buttons
                HStack(spacing: 12) {
                    ForEach(Constants.Bet.presetAmounts, id: \.self) { amount in
                        Button {
                            showCustomAmount = false
                            betsVM.newBetAmountCents = amount
                        } label: {
                            Text(amount.dollarsFormatted)
                                .font(.headline)
                                .foregroundStyle(
                                    betsVM.newBetAmountCents == amount
                                        ? Color(Constants.Colors.backgroundPrimary)
                                        : Color(Constants.Colors.textPrimary)
                                )
                                .padding(.horizontal, 14)
                                .padding(.vertical, 10)
                                .background(
                                    betsVM.newBetAmountCents == amount
                                        ? Color(Constants.Colors.gold)
                                        : Color(Constants.Colors.backgroundSecondary)
                                )
                                .cornerRadius(10)
                        }
                    }
                }

                // Custom amount
                if showCustomAmount {
                    HStack {
                        Text("$")
                            .font(.title2.bold())
                            .foregroundStyle(Color(Constants.Colors.gold))
                        TextField("Amount", text: $customAmountText)
                            .keyboardType(.numberPad)
                            .font(.title2.bold())
                            .foregroundStyle(Color(Constants.Colors.textPrimary))
                            .onChange(of: customAmountText) { _, newValue in
                                if let dollars = Int(newValue) {
                                    let cents = dollars * 100
                                    betsVM.newBetAmountCents = min(max(cents, Constants.Bet.minimumAmountCents), Constants.Bet.maximumAmountCents)
                                }
                            }
                    }
                    .padding()
                    .background(Color(Constants.Colors.backgroundSecondary))
                    .cornerRadius(12)
                } else {
                    Button {
                        showCustomAmount = true
                    } label: {
                        Text("ENTER CUSTOM AMOUNT")
                            .font(.caption.bold())
                            .foregroundStyle(Color(Constants.Colors.gold))
                            .tracking(1)
                    }
                }

                Spacer()

                NavigationLink(destination: DeadlinePickerView().environmentObject(betsVM)) {
                    Text("Next")
                        .font(.headline)
                        .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(Constants.Colors.gold))
                        .cornerRadius(14)
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}
