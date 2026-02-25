import SwiftUI

struct DeadlinePickerView: View {
    @EnvironmentObject var betsVM: BetsViewModel

    private var minDate: Date {
        Calendar.current.date(byAdding: .day, value: Constants.Bet.minimumDeadlineDays, to: .now)!
    }

    private var maxDate: Date {
        Calendar.current.date(byAdding: .day, value: Constants.Bet.maximumDeadlineDays, to: .now)!
    }

    var body: some View {
        ZStack {
            Color(Constants.Colors.backgroundPrimary)
                .ignoresSafeArea()

            VStack(spacing: 24) {
                StepProgressBar(currentStep: 3, totalSteps: 4)
                    .padding(.top, 8)

                VStack(alignment: .leading, spacing: 8) {
                    Text("When\u{2019}s the deadline?")
                        .font(.largeTitle.bold())
                        .foregroundStyle(Color(Constants.Colors.textPrimary))

                    Text("You\u{2019}ve got \(betsVM.newBetDeadline.countdownString) to get it done.")
                        .foregroundStyle(.secondary)
                        .font(.subheadline)
                }
                .frame(maxWidth: .infinity, alignment: .leading)

                DatePicker(
                    "Deadline",
                    selection: $betsVM.newBetDeadline,
                    in: minDate...maxDate,
                    displayedComponents: .date
                )
                .datePickerStyle(.graphical)
                .tint(Color(Constants.Colors.gold))
                .colorScheme(.dark)

                Spacer()

                NavigationLink(destination: BetConfirmationView().environmentObject(betsVM)) {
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
