
import SwiftUI

struct MainView: View {
    let isAdmin: Bool

    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                HStack {
                    Text("Pnut X")
                        .font(.largeTitle.bold())

                    Spacer()

                    if isAdmin {
                        NavigationLink {
                            AdminView()
                        } label: {
                            Image(systemName: "shield.lefthalf.filled")
                                .font(.system(size: 25))
                                .foregroundStyle(.orange)
                        }
                    }

                    NavigationLink {
                        ProfileView()
                    } label: {
                        Image(systemName: "person.crop.circle")
                            .font(.system(size: 28))
                    }
                }
                .padding()

                TextField("Поиск по Pnut ID", text: $searchText)
                    .padding()
                    .background(Color.gray.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .padding(.horizontal)

                Spacer()

                Image(systemName: "bubble.left.and.bubble.right")
                    .font(.system(size: 55))
                    .foregroundStyle(.blue)

                Text("Пока нет чатов")
                    .font(.title3.bold())

                Text("Найди пользователя и начни общение")
                    .foregroundStyle(.secondary)

                Spacer()
            }
            .background(Color.black)
            .foregroundStyle(.white)
        }
    }
}
