import SwiftUI

struct ContentView: View {
    @State private var breathing = false
    @State private var focusMinutes = 25
    @State private var secondsLeft: Int? = nil
    @State private var inspiration = "抽一张，今晚只做一件小事。"
    private let cards = ["给一个很久没联系的人发句话", "把桌面清到只剩三样东西", "写下明天最重要的一件事", "听一首完整的歌，什么都不做", "出门走十分钟，不带目的"]
    private let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    breathingCard
                    focusCard
                    inspirationCard
                    sleepCard
                }
                .padding()
            }
            .navigationTitle("今晚小工具")
            .background(Color(.systemGroupedBackground))
        }
        .onReceive(timer) { _ in
            guard let s = secondsLeft, s > 0 else { return }
            secondsLeft = s - 1
        }
    }

    private var breathingCard: some View {
        card(title: "呼吸放松", icon: "wind") {
            Circle()
                .fill(.teal.opacity(0.35))
                .frame(width: breathing ? 150 : 90, height: breathing ? 150 : 90)
                .animation(.easeInOut(duration: 4).repeatForever(autoreverses: true), value: breathing)
                .frame(height: 170)
            Button(breathing ? "停止" : "开始 4 秒呼吸") { breathing.toggle() }
                .buttonStyle(.borderedProminent)
        }
    }

    private var focusCard: some View {
        card(title: "专注计时", icon: "timer") {
            if let s = secondsLeft {
                Text(String(format: "%02d:%02d", s / 60, s % 60))
                    .font(.system(size: 48, weight: .semibold, design: .rounded))
                Button("结束") { secondsLeft = nil }
            } else {
                Stepper("\(focusMinutes) 分钟", value: $focusMinutes, in: 5...90, step: 5)
                Button("开始专注") { secondsLeft = focusMinutes * 60 }
                    .buttonStyle(.borderedProminent)
            }
        }
    }

    private var inspirationCard: some View {
        card(title: "随机灵感", icon: "sparkles") {
            Text(inspiration).font(.title3).multilineTextAlignment(.center)
            Button("抽一张") { inspiration = cards.randomElement() ?? inspiration }
                .buttonStyle(.borderedProminent)
        }
    }

    private var sleepCard: some View {
        card(title: "睡眠周期", icon: "moon.stars") {
            Text("现在睡下，按 90 分钟一个周期，建议在这些时间醒来：")
                .foregroundStyle(.secondary)
            ForEach([4, 5, 6], id: \.self) { cycles in
                let wake = Date().addingTimeInterval(Double(cycles) * 90 * 60 + 14 * 60)
                HStack {
                    Text("\(cycles) 个周期").foregroundStyle(.secondary)
                    Spacer()
                    Text(wake, format: .dateTime.hour().minute()).bold()
                }
            }
        }
    }

    private func card<Content: View>(title: String, icon: String, @ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 14) {
            Label(title, systemImage: icon).font(.headline)
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 20))
    }
}

#Preview { ContentView() }
