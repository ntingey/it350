import SwiftUI

struct ContentView: View {
    private let quote: DailyQuote = QuotesData.quoteForToday()

    var body: some View {
        ZStack {
            Color.black
                .ignoresSafeArea()

            VStack(spacing: 32) {
                Spacer()

                Text("\u{201C}")
                    .font(.system(size: 80, weight: .thin, design: .serif))
                    .foregroundColor(.white.opacity(0.3))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 32)

                Text(quote.text)
                    .font(.system(size: 22, weight: .light, design: .serif))
                    .foregroundColor(.white)
                    .multilineTextAlignment(.center)
                    .lineSpacing(8)
                    .padding(.horizontal, 40)

                Text("\u{2014} \(quote.author)")
                    .font(.system(size: 15, weight: .regular, design: .default))
                    .foregroundColor(.white.opacity(0.6))
                    .italic()
                    .padding(.top, 8)

                Spacer()

                Text(dayOfYearLabel())
                    .font(.system(size: 12, weight: .light))
                    .foregroundColor(.white.opacity(0.25))
                    .padding(.bottom, 40)
            }
        }
        .preferredColorScheme(.dark)
    }

    private func dayOfYearLabel() -> String {
        let calendar = Calendar.current
        let dayOfYear = calendar.ordinality(of: .day, in: .year, for: Date()) ?? 1
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM d"
        return "\(formatter.string(from: Date()))  \u{00B7}  Day \(dayOfYear)"
    }
}

#Preview {
    ContentView()
}
