import SwiftUI
import UniformTypeIdentifiers

struct Keyboard: View {

    // MARK: - Callbacks
    let onSend: (String) -> Void
    let onFilePicked: (URL) -> Void

    // MARK: - UI State
    @State private var text = ""
    @State private var isShowingPicker = false


    var body: some View {
        VStack(spacing: 0) {

            Spacer() // Chat list is owned by ViewController now

            Divider()

            HStack(spacing: 8) {

                Button {
                    isShowingPicker = true
                } label: {
                    Image(systemName: "plus.circle.fill")
                        .font(.system(size: 26))
                        .foregroundColor(.blue)
                }

                TextField("Message", text: $text)
                    .padding(12)
                    .background(Color(.systemGray6))
                    .cornerRadius(16)

                Button {
                    send()
                } label: {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.system(size: 26))
                        .foregroundColor(text.isEmpty ? .gray : .blue)
                }
                .disabled(text.isEmpty)
            }
            .padding()
        }
        .sheet(isPresented: $isShowingPicker) {
            DocumentPickerView(isPresented: $isShowingPicker) { url in
                onFilePicked(url)
            }
        }
    }

    private func send() {
        let msg = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !msg.isEmpty else { return }
        onSend(msg)
        text = ""
    }
}
