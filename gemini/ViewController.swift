import UIKit
import SwiftUI

class ViewController: UIViewController {

    private let viewModel = ChatViewModel()
    private var hostingController: UIHostingController<ChatView>!

    override func viewDidLoad() {
        super.viewDidLoad()

        let chatView = ChatView(
            viewModel: viewModel,
            onSend: sendMessageToAI,
            onFilePicked: handleFile
        )

        hostingController = UIHostingController(rootView: chatView)

        addChild(hostingController)
        view.addSubview(hostingController.view)
        hostingController.didMove(toParent: self)

        hostingController.view.translatesAutoresizingMaskIntoConstraints = false
        NSLayoutConstraint.activate([
            hostingController.view.topAnchor.constraint(equalTo: view.topAnchor),
            hostingController.view.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            hostingController.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            hostingController.view.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
    }

    // MARK: - OpenAI GPT-5
    private func sendMessageToAI(_ text: String) {
        viewModel.addUserMessage(text)
        viewModel.isTyping = true

        OpenAIService.shared.sendMessage(text: text) { result in
            DispatchQueue.main.async {
                self.viewModel.isTyping = false
                switch result {
                case .success(let reply):
                    self.viewModel.addAIMessage(reply)
                case .failure(let error):
                    self.viewModel.addAIMessage("❌ \(error.localizedDescription)")
                }
            }
        }
    }

    private func handleFile(_ url: URL) {
        print("Picked file:", url.lastPathComponent)
    }
}
