
import SwiftUI

struct AdminView: View {
    @State private var tagName = ""
    @State private var tags = [
        "OWNER",
        "ADMIN",
        "ТИЛКАЙО",
        "ЛЕГЕНДА"
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    HStack {
                        Image(systemName: "crown.fill")
                            .foregroundStyle(.yellow)
                            .font(.system(size: 35))

                        VStack(alignment: .leading) {
                            Text("Pnut X")
                                .font(.title.bold())

                            Text("Панель главного администратора")
                                .font(.caption)
                                .foregroundStyle(.gray)
                        }
                    }

                    Divider()

                    Text("Управление тегами")
                        .font(.title2.bold())

                    Text("Создание новых тегов")
                        .foregroundStyle(.gray)

                    TextField("Название нового тега", text: $tagName)
                        .padding()
                        .background(Color.gray.opacity(0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 12))

                    Button {
                        let newTag = tagName
                            .trimmingCharacters(in: .whitespaces)

                        if !newTag.isEmpty {
                            tags.append(newTag.uppercased())
                            tagName = ""
                        }
                    } label: {
                        Label("Создать тег", systemImage: "plus")
                            .fontWeight(.bold)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    Divider()

                    Text("Список тегов")
                        .font(.title2.bold())

                    ForEach(tags, id: \.self) { tag in
                        HStack {
                            Text(tag)
                                .fontWeight(.bold)

                            Spacer()

                            Button(role: .destructive) {
                                tags.removeAll { $0 == tag }
                            } label: {
                                Image(systemName: "trash")
                            }
                        }
                        .padding()
                        .background(Color.gray.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }

                    Divider()

                    Text("Управление пользователями")
                        .font(.title2.bold())

                    Text("Здесь появится поиск пользователей и выдача им тегов, блокировка и управление аккаунтами.")
                        .foregroundStyle(.gray)
                }
                .padding()
            }
            .background(Color.black)
            .foregroundStyle(.white)
            .navigationTitle("Админ-панель")
        }
        .preferredColorScheme(.dark)
    }
}
