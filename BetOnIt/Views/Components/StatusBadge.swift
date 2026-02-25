import SwiftUI

struct StatusBadge: View {
    let status: BetStatus

    var body: some View {
        Text(label)
            .font(.caption2.bold())
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(color.opacity(0.2))
            .foregroundStyle(color)
            .clipShape(Capsule())
    }

    private var label: String {
        switch status {
        case .pendingAcceptance: "PENDING"
        case .active: "ACTIVE"
        case .proofSubmitted: "AWAITING VERDICT"
        case .won: "WON"
        case .lost: "LOST"
        case .cancelled: "CANCELLED"
        case .expired: "EXPIRED"
        }
    }

    private var color: Color {
        switch status {
        case .active, .proofSubmitted: Color(Constants.Colors.gold)
        case .won: Color(Constants.Colors.green)
        case .lost, .expired: Color(Constants.Colors.red)
        default: .secondary
        }
    }
}
