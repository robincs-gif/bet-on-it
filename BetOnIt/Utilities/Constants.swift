import Foundation

enum Constants {
    // MARK: - Bet Constraints
    enum Bet {
        static let descriptionMaxLength = 150
        static let minimumAmountCents = 500    // $5
        static let maximumAmountCents = 20_000 // $200
        static let presetAmounts = [500, 1000, 2000, 5000, 10000] // $5, $10, $20, $50, $100
        static let minimumDeadlineDays = 1
        static let maximumDeadlineDays = 30
        static let defaultDeadlineDays = 7
        static let acceptanceTimeoutHours = 48
        static let verificationTimeoutHours = 48
        static let proofSubmissionTimeoutHours = 24
    }

    // MARK: - Media
    enum Media {
        static let maxVideoSeconds = 30
    }

    // MARK: - Asset Color Names
    enum Colors {
        static let accent = "AccentColor"
        static let green = "AccentGreen"
        static let red = "AccentRed"
        static let gold = "AccentGold"
        static let backgroundPrimary = "BackgroundPrimary"
        static let backgroundSecondary = "BackgroundSecondary"
        static let textPrimary = "TextPrimary"
    }

    // MARK: - Payment Deep Links
    enum PaymentLinks {
        static let venmo = "venmo://paycharge"
        static let zelle = "zelle://"
        static let cashApp = "cashapp://"
    }

    // MARK: - Supabase Storage Buckets
    enum Storage {
        static let proofMediaBucket = "proof-media"
        static let avatarsBucket = "avatars"
    }
}
