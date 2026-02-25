import SwiftUI

// MARK: - Date Countdown Formatter

extension Date {
    /// Returns a human-readable countdown string like "3d 5h" or "2h 30m"
    var countdownString: String {
        let interval = timeIntervalSince(Date.now)
        guard interval > 0 else { return "Expired" }

        let days = Int(interval) / 86400
        let hours = (Int(interval) % 86400) / 3600
        let minutes = (Int(interval) % 3600) / 60

        if days > 0 {
            return "\(days)d \(hours)h"
        } else if hours > 0 {
            return "\(hours)h \(minutes)m"
        } else {
            return "\(minutes)m"
        }
    }
}

// MARK: - Cents to Dollars

extension Int {
    /// Converts cents to a formatted dollar string, e.g. 2000 → "$20"
    var dollarsFormatted: String {
        let dollars = Double(self) / 100.0
        if dollars.truncatingRemainder(dividingBy: 1) == 0 {
            return "$\(Int(dollars))"
        }
        return String(format: "$%.2f", dollars)
    }
}

// MARK: - Card Style Modifier

struct CardStyle: ViewModifier {
    func body(content: Content) -> some View {
        content
            .padding()
            .background(Color(Constants.Colors.backgroundSecondary))
            .cornerRadius(16)
    }
}

extension View {
    func cardStyle() -> some View {
        modifier(CardStyle())
    }
}
