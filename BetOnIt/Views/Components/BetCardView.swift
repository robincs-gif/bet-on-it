import SwiftUI

struct BetCardView: View {
    let bet: Bet
    var opponentName: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Top row: description + amount
            HStack(alignment: .top) {
                Text(bet.description)
                    .font(.headline)
                    .foregroundStyle(Color(Constants.Colors.textPrimary))
                    .lineLimit(2)
                    .multilineTextAlignment(.leading)
                Spacer()
                Text(bet.amountCents.dollarsFormatted)
                    .font(.title3.bold())
                    .foregroundStyle(Color(Constants.Colors.gold))
            }

            // Middle row: opponent name
            if let opponentName {
                HStack(spacing: 6) {
                    Circle()
                        .fill(Color.gray.opacity(0.4))
                        .frame(width: 20, height: 20)
                        .overlay(
                            Text(String(opponentName.prefix(1)).uppercased())
                                .font(.system(size: 10, weight: .bold))
                                .foregroundStyle(.white)
                        )
                    Text("vs \(opponentName)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }
            }

            // Bottom row: status + countdown
            HStack {
                StatusBadge(status: bet.status)
                Spacer()
                HStack(spacing: 4) {
                    Image(systemName: "clock")
                        .font(.caption2)
                    Text(bet.deadline.countdownString)
                        .font(.caption)
                }
                .foregroundStyle(.secondary)
            }
        }
        .cardStyle()
    }
}
