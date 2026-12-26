
import SwiftUI

struct AuthView: View {
    @State private var phone = ""
    @State private var code = ""
    @State private var isCodeScreen = false

    var body: some View {
        VStack(spacing: 25) {
            Spacer()

            Image(systemName: "bubble.left.and.bubble.right.fill")
                .font(.system(size: 65))
                .foregroundStyle(.blue)

            Text("Pnut X")
                .font(.system(size: 36, weight: .bold))
                .foregroundStyle(.white)

            Text(isCodeScreen ? "Подтверждение номера" : "Добро пожаловать!")
                .font(.title2.bold())
                .foregroundStyle(.white)

            if !isCodeScreen {
                Text("Введите номер телефона")
                    .foregroundStyle(.gray)

                TextField("+7 777 123 45 67", text: $phone)
                    .keyboardType(.phonePad)
                    .padding()
                    .background(Color.white.opacity(0.1))
                    .clipShape(RoundedRectangle(cornerRadius: 14))
                    .foregroundStyle(.white)

                Button {
                    isCodeScreen = true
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
                Text("Введите шестизначный код")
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
                    // Подключим серверную проверку кода позже.
                } label: {
                    Text("Подтвердить")
                        .fontWeight(.bold)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                }

                Button("Изменить номер") {
                    isCodeScreen = false
                    code = ""
                }
                .foregroundStyle(.blue)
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
