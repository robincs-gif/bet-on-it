import SwiftUI

struct BetConfirmationView: View {
    @EnvironmentObject var betsVM: BetsViewModel
    @EnvironmentObject var authVM: AuthViewModel
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        ZStack {
            Color(Constants.Colors.backgroundPrimary)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                VStack(spacing: 8) {
                    Image(systemName: "lock.fill")
                        .font(.system(size: 40))
                        .foregroundStyle(Color(Constants.Colors.gold))

                    Text("Lock it in?")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color(Constants.Colors.textPrimary))

                    Text("Review your bet before it goes live.")
                        .foregroundStyle(.secondary)
                        .font(.subheadline)
                }

                // Summary card
                VStack(alignment: .leading, spacing: 16) {
                    SummaryRow(label: "THE BET", value: betsVM.newBetDescription)
                    Divider().background(.gray.opacity(0.3))
                    SummaryRow(label: "STAKES", value: betsVM.newBetAmountCents.dollarsFormatted, valueColor: Color(Constants.Colors.gold))
                    Divider().background(.gray.opacity(0.3))
                    SummaryRow(label: "DEADLINE", value: betsVM.newBetDeadline.formatted(date: .abbreviated, time: .omitted))
                }
                .cardStyle()

                Spacer()

                Button {
                    Task {
                        if let userId = authVM.currentUserId {
                            await betsVM.createBet(creatorId: userId)
                            dismiss()
                        }
                    }
                } label: {
                    HStack {
                        Image(systemName: "lock.fill")
                        Text("Lock It In")
                            .font(.headline)
                    }
                    .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(Constants.Colors.gold))
                    .cornerRadius(14)
                }
                .disabled(betsVM.isLoading)
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
    }
}

private struct SummaryRow: View {
    let label: String
    let value: String
    var valueColor: Color = Color(Constants.Colors.textPrimary)

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(label)
                .font(.caption.bold())
                .foregroundStyle(.secondary)
                .tracking(1)
            Text(value)
                .font(.body.bold())
                .foregroundStyle(valueColor)
        }
    }
}
