import SwiftUI

struct ChatView: View {

    @ObservedObject var viewModel: ChatViewModel

    let onSend: (String) -> Void
    let onFilePicked: (URL) -> Void

    var body: some View {
        VStack(spacing: 0) {

            ScrollViewReader { proxy in
                ScrollView {
                    LazyVStack(spacing: 12) {
                        ForEach(viewModel.messages) { msg in
                            ChatBubble(msg)
                                .id(msg.id)
                        }

                        if viewModel.isTyping {
                            Text("AI is typing…")
                                .foregroundColor(.gray)
                                .frame(maxWidth: .infinity, alignment: .leading)
                                .padding(.leading)
                        }
                    }
                    .padding(.top, 10)
                }
                .onChange(of: viewModel.messages.count) { _ in
                    if let last = viewModel.messages.last {
                        proxy.scrollTo(last.id, anchor: .bottom)
                    }
                }
            }

            Divider()

            Keyboard(
                onSend: onSend,
                onFilePicked: onFilePicked
            )
        }
    }
}
