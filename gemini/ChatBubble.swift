//
//  ChatBubble.swift
//  gemini
//
//  Created by Pankaj Singh on 27/12/25.
//

import SwiftUI

struct ChatBubble: View {
    let message: ChatMessage

    init(_ message: ChatMessage) {
        self.message = message
    }

    var body: some View {
        HStack {
            if message.isUser {
                Spacer()
                Text(message.text)
                    .padding(12)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(16)
            } else {
                Text(message.text)
                    .padding(12)
                    .background(Color.gray.opacity(0.2))
                    .foregroundColor(.black)
                    .cornerRadius(16)
                Spacer()
            }
        }
        .padding(.horizontal)
    }
}

