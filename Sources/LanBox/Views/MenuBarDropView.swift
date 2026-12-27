import SwiftUI

@MainActor
final class MenuBarDropState: ObservableObject {
    @Published var isTargeted = false
    @Published var isReceiving = false
    @Published var fileCount = 1
}

/// 只负责投放反馈；拖放由外层 AppKit 视图接收，避免抢走 Finder 的拖拽会话。
struct MenuBarDropView: View {
    @ObservedObject var state: MenuBarDropState
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.colorScheme) private var colorScheme
    @State private var appeared = false

    private var accent: Color {
        state.isTargeted ? Color(red: 0.25, green: 0.66, blue: 0.86) : Color(red: 0.48, green: 0.62, blue: 0.70)
    }

    var body: some View {
        VStack(spacing: 6) {
            Text("LanBox")
                .font(.system(size: 11, weight: .medium))
                .foregroundStyle(.secondary)
            basket
                .frame(width: 150, height: 120)
                .scaleEffect(reduceMotion || appeared ? 1 : 0.92, anchor: .top)
            Text(state.isReceiving ? "正在加入共享…" : (state.isTargeted ? "松手，投进篮筐" : "拖进篮筐，即可共享"))
                .font(.system(size: 14, weight: .semibold))
            Text(state.fileCount > 1 ? "\(state.fileCount) 个项目" : "文件和文件夹")
                .font(.system(size: 11))
                .foregroundStyle(.secondary)
        }
        .frame(width: 244, height: 212)
        .background {
            RoundedRectangle(cornerRadius: 24, style: .continuous)
                .fill(.regularMaterial)
                .overlay {
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .fill(accent.opacity(state.isTargeted ? 0.09 : 0.025))
                }
                .overlay {
                    RoundedRectangle(cornerRadius: 24, style: .continuous)
                        .strokeBorder(state.isTargeted ? accent.opacity(0.65) : Color.primary.opacity(0.10), lineWidth: 1)
                }
                .shadow(color: .black.opacity(colorScheme == .dark ? 0.24 : 0.12), radius: 7, y: 3)
        }
        .frame(width: 264, height: 232)
        .animation(reduceMotion ? nil : .spring(response: 0.32, dampingFraction: 0.78), value: state.isTargeted)
        .animation(reduceMotion ? nil : .easeInOut(duration: 0.28), value: state.isReceiving)
        .onAppear {
            withAnimation(reduceMotion ? nil : .spring(response: 0.34, dampingFraction: 0.82)) { appeared = true }
        }
        .accessibilityElement(children: .combine)
    }

    /// 篮筐的位置固定，文件从后沿与前沿之间落下。
    private var basket: some View {
        ZStack {
            Path { net in
                net.move(to: CGPoint(x: 35, y: 70))
                net.addQuadCurve(to: CGPoint(x: 51, y: 109), control: CGPoint(x: 49, y: 90))
                net.addQuadCurve(to: CGPoint(x: 99, y: 109), control: CGPoint(x: 75, y: 116))
                net.addQuadCurve(to: CGPoint(x: 115, y: 70), control: CGPoint(x: 101, y: 90))
                for (top, bottom) in [(40, 66), (58, 84), (110, 84), (92, 66)] {
                    net.move(to: CGPoint(x: top, y: 75))
                    net.addLine(to: CGPoint(x: bottom, y: 110))
                }
            }
            .stroke(LinearGradient(colors: [.blue, .cyan, .blue], startPoint: .top, endPoint: .bottom),
                    style: StrokeStyle(lineWidth: 4.5, lineCap: .round, lineJoin: .round))

            Ellipse()
                .fill(Color(red: 0.83, green: 0.32, blue: 0.10))
                .stroke(.orange, lineWidth: 6)
                .frame(width: 88, height: 20)
                .offset(y: 10)

            Image(systemName: state.fileCount > 1 ? "doc.on.doc.fill" : "doc.fill")
                .font(.system(size: 52))
                .foregroundStyle(LinearGradient(colors: [.cyan, .blue, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing))
                .overlay {
                    Image(systemName: "wifi")
                        .font(.system(size: 19, weight: .bold))
                        .foregroundStyle(.white)
                        .offset(x: state.fileCount > 1 ? -5 : 0, y: state.fileCount > 1 ? 8 : 4)
                }
                .shadow(color: .blue.opacity(0.22), radius: 4, y: 2)
                .rotationEffect(.degrees(state.isReceiving ? 0 : (state.isTargeted ? 14 : -10)))
                .scaleEffect(state.isReceiving ? 0.55 : 1)
                .offset(x: state.isTargeted || state.isReceiving ? 0 : -19,
                        y: state.isReceiving ? 26 : (state.isTargeted ? -12 : -21))
                .opacity(state.isReceiving ? 0 : 1)

            Path { rim in
                rim.move(to: CGPoint(x: 31, y: 70))
                rim.addCurve(to: CGPoint(x: 119, y: 70), control1: CGPoint(x: 31, y: 84), control2: CGPoint(x: 119, y: 84))
            }
            .stroke(LinearGradient(colors: [.orange, Color(red: 1, green: 0.63, blue: 0.12), Color(red: 0.96, green: 0.32, blue: 0.09)],
                                   startPoint: .top, endPoint: .bottom),
                    style: StrokeStyle(lineWidth: 10, lineCap: .round))
        }
        .scaleEffect(state.isTargeted && !state.isReceiving ? 1.045 : 1)
        .accessibilityHidden(true)
    }
}
