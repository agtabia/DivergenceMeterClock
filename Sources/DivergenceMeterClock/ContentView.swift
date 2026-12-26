import SwiftUI

struct ContentView: View {
    @State private var now = Date()
    @State private var divergence = 1.048596
    @State private var flicker = false
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            RadialGradient(colors: [Color.orange.opacity(0.18), .clear],
                           center: .center, startRadius: 40, endRadius: 420)
                .ignoresSafeArea()

            VStack(spacing: 28) {
                Text("DIVERGENCE")
                    .font(.system(size: 15, weight: .semibold, design: .monospaced))
                    .tracking(6)
                    .foregroundStyle(.orange.opacity(0.75))

                nixieText(String(format: "%.6f", divergence), size: 54)

                Rectangle()
                    .fill(Color.orange.opacity(0.35))
                    .frame(height: 1)
                    .padding(.horizontal, 36)

                nixieText(timeText, size: 44)

                Text(dateText)
                    .font(.system(size: 16, design: .monospaced))
                    .foregroundStyle(.orange.opacity(0.7))

                Text("タップで世界線を変える / 長押しで 1.048596")
                    .font(.footnote)
                    .foregroundStyle(.white.opacity(0.45))
                    .padding(.top, 8)
            }
            .padding()
            .opacity(flicker ? 0.72 : 1)
        }
        .contentShape(Rectangle())
        .onTapGesture { randomize() }
        .onLongPressGesture { setDivergence(1.048596) }
        .onReceive(timer) { now = $0 }
        .statusBarHidden(true)
    }

    private var timeText: String {
        let f = DateFormatter()
        f.dateFormat = "HH:mm:ss"
        return f.string(from: now)
    }

    private var dateText: String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "ja_JP")
        f.dateFormat = "yyyy/MM/dd (E)"
        return f.string(from: now)
    }

    private func nixieText(_ text: String, size: CGFloat) -> some View {
        Text(text)
            .font(.system(size: size, weight: .light, design: .monospaced))
            .foregroundStyle(Color(red: 1, green: 0.55, blue: 0.12))
            .shadow(color: .orange, radius: 6)
            .shadow(color: .orange.opacity(0.8), radius: 18)
            .shadow(color: .red.opacity(0.45), radius: 30)
            .minimumScaleFactor(0.5)
            .lineLimit(1)
    }

    private func randomize() {
        let choices = [0.337187, 0.409431, 0.523299, 0.571046, 0.615711,
                       0.677282, 1.048596, 1.130426, 1.382733]
        setDivergence(choices.randomElement() ?? 1.048596)
    }

    private func setDivergence(_ value: Double) {
        withAnimation(.easeInOut(duration: 0.08)) { flicker = true }
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.09) {
            divergence = value
            withAnimation(.easeInOut(duration: 0.12)) { flicker = false }
        }
    }
}

#Preview {
    ContentView()
}
