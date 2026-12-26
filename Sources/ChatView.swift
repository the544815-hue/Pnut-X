
import SwiftUI

struct ChatView: View {
    @State private var messageText = ""

    @State private var messages: [String] = [
        "Добро пожаловать в Pnut X!",
        "Это начало нашей переписки."
    ]

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(spacing: 14) {
                    ForEach(messages.indices, id: \.self) { index in
                        HStack {
                            Spacer()

                            Text(messages[index])
                                .padding(12)
                                .background(Color.blue)
                                .foregroundStyle(.white)
                                .clipShape(RoundedRectangle(cornerRadius: 16))
                        }
                    }
                }
                .padding()
            }

            HStack(spacing: 10) {
                TextField("Сообщение...", text: $messageText)
                    .padding(12)
                    .background(Color.gray.opacity(0.15))
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                Button {
                    let text = messageText.trimmingCharacters(in: .whitespacesAndNewlines)

                    if !text.isEmpty {
                        messages.append(text)
                        messageText = ""
                    }
                } label: {
                    Image(systemName: "paperplane.fill")
                        .font(.title2)
                        .foregroundStyle(.blue)
                }
            }
            .padding()
        }
        .background(Color.black.ignoresSafeArea())
        .foregroundStyle(.white)
        .navigationTitle("Переписка")
        .navigationBarTitleDisplayMode(.inline)
    }
}
