//
//  KeyboardObserver.swift
//  gemini
//
//  Created by Pankaj Singh on 23/12/25.
//

import SwiftUI
import Combine

final class KeyboardObserver: ObservableObject {
    @Published var height: CGFloat = 0
    private var cancellables = Set<AnyCancellable>()

    init() {
        NotificationCenter.default.publisher(
            for: UIResponder.keyboardWillShowNotification
        )
        .merge(
            with: NotificationCenter.default.publisher(
                for: UIResponder.keyboardWillChangeFrameNotification
            )
        )
        .compactMap { $0.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? CGRect }
        .map { $0.height }
        .assign(to: &$height)

        NotificationCenter.default.publisher(
            for: UIResponder.keyboardWillHideNotification
        )
        .map { _ in CGFloat(0) }
        .assign(to: &$height)
    }
}

