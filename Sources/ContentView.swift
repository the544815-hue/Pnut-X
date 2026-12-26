
import SwiftUI

struct ContentView: View {
    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {
                Spacer()

                Image(systemName: "bubble.left.and.bubble.right.fill")
                    .font(.system(size: 75))
                    .foregroundStyle(.blue)

                Text("Pnut X")
                    .font(.system(size: 36, weight: .bold))

                Text("Твой новый мессенджер")
                    .font(.title3)
                    .foregroundStyle(.gray)

                Spacer()

                Text("Добро пожаловать в Pnut X")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .padding(.bottom, 30)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.black)
            .foregroundStyle(.white)
        }
    }
}

#Preview {
    ContentView()
}
