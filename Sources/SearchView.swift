
import SwiftUI

struct SearchView: View {
    @State private var pnutID = ""
    @State private var message = ""

    var body: some View {
        VStack(spacing: 25) {
            Image(systemName: "person.2.wave.2.fill")
                .font(.system(size: 65))
                .foregroundStyle(.blue)

            Text("Найти пользователя")
                .font(.title.bold())

            Text("Введи шестизначный Pnut ID")
                .foregroundStyle(.gray)

            TextField("000000", text: $pnutID)
                .keyboardType(.numberPad)
                .multilineTextAlignment(.center)
                .font(.title)
                .padding()
                .background(Color.gray.opacity(0.15))
                .clipShape(RoundedRectangle(cornerRadius: 14))
                .onChange(of: pnutID) { newValue in
                    pnutID = String(newValue.filter(\.isNumber).prefix(6))
                }

            Button("Найти") {
                if pnutID.count == 6 {
                    message = "Поиск подключим к серверу."
                } else {
                    message = "Pnut ID должен состоять из 6 цифр."
                }
            }
            .fontWeight(.bold)
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.blue)
            .foregroundStyle(.white)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            Text(message)
                .foregroundStyle(.gray)

            Spacer()
        }
        .padding(25)
        .background(Color.black.ignoresSafeArea())
        .foregroundStyle(.white)
        .navigationTitle("Поиск")
    }
}
