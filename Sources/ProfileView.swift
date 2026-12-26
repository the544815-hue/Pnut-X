
import SwiftUI

struct ProfileView: View {
    @State private var username = "Новый пользователь"
    @State private var bio = "Пользователь Pnut X"

    var body: some View {
        VStack(spacing: 25) {
            Spacer()

            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 110))
                .foregroundStyle(.blue)

            TextField("Твоё имя", text: $username)
                .font(.title2.bold())
                .multilineTextAlignment(.center)

            Text("Pnut ID: пока не назначен")
                .font(.headline)
                .foregroundStyle(.blue)

            TextField("О себе", text: $bio)
                .multilineTextAlignment(.center)
                .padding()

            Spacer()

            Button("Сохранить профиль") {
                // Сохранение подключим к серверу.
            }
            .fontWeight(.bold)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 14))
        }
        .padding(25)
        .background(Color.black.ignoresSafeArea())
        .foregroundStyle(.white)
        .navigationTitle("Мой профиль")
        .navigationBarTitleDisplayMode(.inline)
    }
}
