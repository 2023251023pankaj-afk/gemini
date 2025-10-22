import Foundation

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool

    static func user(_ text: String) -> ChatMessage {
        ChatMessage(text: text, isUser: true)
    }

    static func ai(_ text: String) -> ChatMessage {
        ChatMessage(text: text, isUser: false)
    }
}
