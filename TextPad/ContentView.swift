import SwiftUI
import UIKit

struct ContentView: View {
    @AppStorage("notepadText") private var text: String = ""
    @State private var showingShare = false
    @State private var showingClearConfirm = false
    @FocusState private var isEditorFocused: Bool

    private var characterCount: Int { text.count }
    private var wordCount: Int {
        text.split { $0.isWhitespace || $0.isNewline }.count
    }

    var body: some View {
        NavigationView {
            VStack(spacing: 12) {
                HStack {
                    Label("\(characterCount) символов", systemImage: "textformat.size")
                    Spacer()
                    Label("\(wordCount) слов", systemImage: "text.word.spacing")
                }
                .font(.footnote)
                .foregroundColor(.secondary)
                .padding(.horizontal)

                ZStack(alignment: .topLeading) {
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .fill(.thinMaterial)

                    TextEditor(text: $text)
                        .focused($isEditorFocused)
                        .font(.system(size: 18, design: .default))
                        .padding(10)
                        .background(Color.clear)
                        .overlay(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .strokeBorder(Color.secondary.opacity(0.25), lineWidth: 1)
                        )

                    if text.isEmpty {
                        Text("Пиши тут текст…")
                            .foregroundColor(.secondary)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 18)
                            .allowsHitTesting(false)
                    }
                }
                .padding(.horizontal)
            }
            .navigationTitle("TextPad")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    Button {
                        UIPasteboard.general.string = text
                    } label: {
                        Image(systemName: "doc.on.doc")
                    }
                    .disabled(text.isEmpty)
                    .accessibilityLabel("Копировать")

                    Button {
                        showingShare = true
                    } label: {
                        Image(systemName: "square.and.arrow.up")
                    }
                    .disabled(text.isEmpty)
                    .accessibilityLabel("Поделиться")
                }

                ToolbarItemGroup(placement: .navigationBarLeading) {
                    Button("Очистить") {
                        showingClearConfirm = true
                    }
                    .disabled(text.isEmpty)
                }

                ToolbarItemGroup(placement: .keyboard) {
                    Button("Вставить") {
                        if let clipboard = UIPasteboard.general.string, !clipboard.isEmpty {
                            if text.isEmpty {
                                text = clipboard
                            } else {
                                text += clipboard
                            }
                        }
                    }
                    Spacer()
                    Button("Готово") {
                        isEditorFocused = false
                    }
                }
            }
            .sheet(isPresented: $showingShare) {
                ShareSheet(items: [text])
            }
            .confirmationDialog("Очистить текст?", isPresented: $showingClearConfirm, titleVisibility: .visible) {
                Button("Очистить", role: .destructive) {
                    text = ""
                }
                Button("Отмена", role: .cancel) {}
            }
        }
        .navigationViewStyle(StackNavigationViewStyle())
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
