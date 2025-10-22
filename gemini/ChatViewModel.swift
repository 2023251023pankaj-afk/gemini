import Foundation
import Combine

final class ChatViewModel: ObservableObject {

    @Published var messages: [ChatMessage] = []
    @Published var isTyping: Bool = false

    func addUserMessage(_ text: String) {
        messages.append(.user(text))
    }

    func addAIMessage(_ text: String) {
        messages.append(.ai(text))
    }
}
