import SwiftUI

struct ContentView: View {
    @State private var lockStrength: Double = 0.90
    @State private var menuPosition = CGSize(width: 0, height: -200)

    var body: some View {
        ZStack {
            // 90% BODY LOCK TARGET
            Circle()
                .stroke(Color.red, lineWidth: 2)
                .frame(width: 35, height: 35)
                .overlay(Text("90%").font(.system(size: 7)).foregroundColor(.red))

            // FLOATING MENU
            VStack(alignment: .leading, spacing: 10) {
                Text("STRIKE_ENGINE // ACTIVE").font(.system(size: 10, design: .monospaced)).foregroundColor(.red).bold()
                Divider().background(Color.red)
                Text("LOCK_RATIO: \(Int(lockStrength * 100))%")
                Slider(value: $lockStrength, in: 0.1...1.0).accentColor(.red)
            }
            .padding().background(Color.black.opacity(0.85)).cornerRadius(8)
            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.red, lineWidth: 1))
            .foregroundColor(.red).frame(width: 170).offset(menuPosition)
            .gesture(DragGesture().onChanged { self.menuPosition = $0.translation })
        }
    }
}
