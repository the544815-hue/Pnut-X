
import SwiftUI

struct AuthView: View {
    @State private var email = ""
    @State private var code = ""
    @State private var isCodeScreen = false
    @State private var message = ""

    private let adminEmail = "the544815@gmail.com"

    var body: some View {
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
                Text("Введи свою электронную почту")
                    .foregroundStyle(.gray)

                TextField("name@example.com", text: $email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .foregroundStyle(.white)

                Button {
                    if email.lowercased() == adminEmail {
                        isCodeScreen = true
                        message = "Введи код администратора"
                    } else {
                        message = "Регистрация пользователей будет подключена позже."
                    }
                } label: {
                    Text("Продолжить")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }
            } else {
                Text("Введи шестизначный код")
                    .foregroundStyle(.gray)

                TextField("000000", text: $code)
                    .keyboardType(.numberPad)
                    .multilineTextAlignment(.center)
                    .font(.title)
                    .foregroundStyle(.white)
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                Button {
                    message = "Проверка кода будет подключена через сервер."
                } label: {
                    Text("Подтвердить")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }

                Button("Изменить почту") {
                    isCodeScreen = false
                    code = ""
                    message = ""
                }
                .foregroundStyle(.blue)
            }

            if !message.isEmpty {
                Text(message)
                    .font(.footnote)
                    .foregroundStyle(.gray)
                    .multilineTextAlignment(.center)
            }

            Spacer()

            Text("Pnut X • Твой новый мессенджер")
                .font(.footnote)
                .foregroundStyle(.gray)
        }
        .padding(25)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.black.ignoresSafeArea())
        .preferredColorScheme(.dark)
    }
}

