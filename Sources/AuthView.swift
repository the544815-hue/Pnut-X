
import SwiftUI

struct AuthView: View {
    @State private var email = ""
    @State private var code = ""
    @State private var isCodeScreen = false
    @State private var isLoggedIn = false
    @State private var message = ""

    private let adminEmail = "the544815@gmail.com"

    var body: some View {
        Group {
            if isLoggedIn {
                MainView(isAdmin: true)
            } else {
                loginScreen
            }
        }
        .preferredColorScheme(.dark)
    }

    private var loginScreen: some View {
        VStack(spacing: 24) {
            Spacer()

            Image(systemName: "bubble.left.and.bubble.right.fill")
                .font(.system(size: 65))
                .foregroundStyle(.blue)

            Text("Pnut X")
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(.white)

            Text(isCodeScreen ? "Введи код" : "Добро пожаловать!")
                .font(.title2.bold())
                .foregroundStyle(.white)

            if !isCodeScreen {
                TextField("name@example.com", text: $email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                Button("Продолжить") {
                    if email.trimmingCharacters(in: .whitespacesAndNewlines)
                        .lowercased() == adminEmail {
                        isCodeScreen = true
                        message = "Введи код администратора"
                    } else {
                        message = "Регистрация пользователей появится позже."
                    }
                }
                .buttonStyle(.borderedProminent)
            } else {
                TextField("000000", text: $code)
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.center)
                    .font(.title)
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                Button("Подтвердить") {
                    if code == "878787" {
                        isLoggedIn = true
                    } else {
                        message = "Неверный код!"
                    }
                }
                .buttonStyle(.borderedProminent)

                Button("Изменить почту") {
                    isCodeScreen = false
                    code = ""
                    message = ""
                }
            }

            Text(message)
                .foregroundStyle(.gray)
                .multilineTextAlignment(.center)

            Spacer()

            Text("Pnut X • Твой новый мессенджер")
                .font(.footnote)
                .foregroundStyle(.gray)
        }
        .padding(25)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.ignoresSafeArea())
    }
}
