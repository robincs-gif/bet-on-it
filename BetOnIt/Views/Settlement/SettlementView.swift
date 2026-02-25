import SwiftUI

struct SettlementView: View {
    let bet: Bet

    @EnvironmentObject var authVM: AuthViewModel
    @Environment(\.dismiss) private var dismiss

    private var userWon: Bool {
        let isChallenger = bet.challengerId == authVM.currentUserId
        return bet.status == .won && isChallenger
    }

    private var userLost: Bool {
        let isCreator = bet.creatorId == authVM.currentUserId
        let isChallenger = bet.challengerId == authVM.currentUserId
        let wonByOther = bet.status == .won && isCreator
        let lostDirectly = bet.status == .lost && isChallenger
        return wonByOther || lostDirectly
    }

    var body: some View {
        ZStack {
            Color(Constants.Colors.backgroundPrimary)
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    Spacer(minLength: 20)

                    if userLost {
                        lostView
                    } else {
                        wonView
                    }
                }
                .padding()
            }
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .principal) {
                Text("Settlement")
                    .font(.headline)
                    .foregroundStyle(Color(Constants.Colors.textPrimary))
            }
            if userLost {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .foregroundStyle(Color(Constants.Colors.textPrimary))
                    }
                }
            }
        }
    }

    // MARK: - Won State

    private var wonView: some View {
        VStack(spacing: 24) {
            // Big green checkmark
            Image(systemName: "checkmark.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(Color(Constants.Colors.green))

            Text("YOU WON!")
                .font(.largeTitle.bold())
                .foregroundStyle(Color(Constants.Colors.green))

            Text(bet.amountCents.dollarsFormatted)
                .font(.system(size: 56, weight: .bold))
                .foregroundStyle(Color(Constants.Colors.gold))

            Text("The money stays in your pocket.")
                .foregroundStyle(.secondary)

            // Opponent info card
            HStack {
                Circle()
                    .fill(Color(Constants.Colors.red).opacity(0.2))
                    .frame(width: 44, height: 44)
                    .overlay(
                        Text("CH")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundStyle(Color(Constants.Colors.red))
                    )
                VStack(alignment: .leading) {
                    Text("Opponent")
                        .font(.body.weight(.medium))
                        .foregroundStyle(Color(Constants.Colors.textPrimary))
                    Text("-\(bet.amountCents.dollarsFormatted)")
                        .font(.caption)
                        .foregroundStyle(Color(Constants.Colors.red))
                }
                Spacer()
            }
            .cardStyle()

            Text("TIME FOR THEM TO PAY UP")
                .font(.caption.bold())
                .foregroundStyle(.secondary)
                .tracking(1.5)

            // Send reminder
            Button { } label: {
                HStack {
                    Image(systemName: "bell.fill")
                    Text("SEND REMINDER")
                        .font(.headline)
                }
                .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color(Constants.Colors.gold))
                .cornerRadius(14)
            }

            // Back to arena
            Button {
                dismiss()
            } label: {
                Text("Back to The Arena")
                    .font(.subheadline.weight(.medium))
                    .foregroundStyle(.secondary)
            }
        }
    }

    // MARK: - Lost State

    private var lostView: some View {
        VStack(spacing: 24) {
            // Big red X
            Image(systemName: "xmark.circle.fill")
                .font(.system(size: 80))
                .foregroundStyle(Color(Constants.Colors.red))

            Text("YOU LOST.")
                .font(.largeTitle.bold())
                .foregroundStyle(Color(Constants.Colors.textPrimary))

            Text("Time to pay up.")
                .foregroundStyle(.secondary)

            Text(bet.amountCents.dollarsFormatted)
                .font(.system(size: 56, weight: .bold))
                .foregroundStyle(Color(Constants.Colors.gold))

            // Payment buttons
            VStack(spacing: 12) {
                PaymentRow(name: "Venmo", icon: "v.square.fill", urlString: Constants.PaymentLinks.venmo)
                PaymentRow(name: "Zelle", icon: "z.square.fill", urlString: Constants.PaymentLinks.zelle)
                PaymentRow(name: "Cash App", icon: "dollarsign.square.fill", urlString: Constants.PaymentLinks.cashApp)
            }

            // Guilt quote
            VStack {
                Text("\u{201C}Don\u{2019}t be that person. Your reputation is worth more than \(bet.amountCents.dollarsFormatted).\u{201D}")
                    .font(.subheadline.italic())
                    .foregroundStyle(Color(Constants.Colors.gold))
                    .multilineTextAlignment(.center)
            }
            .padding()
            .background(Color(Constants.Colors.gold).opacity(0.1))
            .cornerRadius(12)

            // Mark as paid
            Button { } label: {
                Text("MARK AS PAID")
                    .font(.headline)
                    .foregroundStyle(Color(Constants.Colors.backgroundPrimary))
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(Constants.Colors.gold))
                    .cornerRadius(14)
            }

            Text("FUNDS ARE SETTLED EXTERNALLY")
                .font(.caption2)
                .foregroundStyle(.secondary)
                .tracking(1)
        }
    }
}

// MARK: - Payment Row

private struct PaymentRow: View {
    let name: String
    let icon: String
    let urlString: String

    var body: some View {
        Button {
            if let url = URL(string: urlString) {
                UIApplication.shared.open(url)
            }
        } label: {
            HStack {
                Image(systemName: icon)
                    .font(.title3)
                    .foregroundStyle(Color(Constants.Colors.gold))
                Text("Pay with \(name)")
                    .font(.body.weight(.medium))
                    .foregroundStyle(Color(Constants.Colors.textPrimary))
                Spacer()
                Image(systemName: "chevron.right")
                    .foregroundStyle(.secondary)
            }
            .padding()
            .background(Color(Constants.Colors.backgroundSecondary))
            .cornerRadius(14)
        }
    }
}
