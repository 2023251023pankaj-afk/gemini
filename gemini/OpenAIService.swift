import Foundation

final class OpenAIService {

    static let shared = OpenAIService()
    private init() {}

    private let apiKey = "YOUR API_KEY"
    private let endpoint = "https://api.openai.com/v1/responses"


    func sendMessage(
        text: String,
        completion: @escaping (Result<String, Error>) -> Void
    ) {

        guard let url = URL(string: endpoint) else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("Bearer \(apiKey)", forHTTPHeaderField: "Authorization")
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")

        // ✅ CORRECT GPT-5 BODY
        let body: [String: Any] = [
            "model": "gpt-5",
            "input": [
                [
                    "role": "user",
                    "content": [
                        ["type": "input_text", "text": text]
                    ]
                ]
            ]
        ]


        request.httpBody = try? JSONSerialization.data(withJSONObject: body)

        URLSession.shared.dataTask(with: request) { data, _, error in

            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else {
                completion(.failure(NSError(domain: "NoData", code: 0)))
                return
            }

            // 🔍 DEBUG (IMPORTANT)
            print("RAW RESPONSE:", String(data: data, encoding: .utf8) ?? "")

            do {
                let decoded = try JSONDecoder().decode(GPT5Response.self, from: data)
                let reply =
                    decoded.output?
                        .flatMap { $0.content ?? [] }
                        .compactMap { $0.text }
                        .joined(separator: "\n")

                completion(.success(
                    reply?.isEmpty == false ? reply! : "⚠️ GPT-5 returned no text"
                ))


            } catch {
                let raw = String(data: data, encoding: .utf8) ?? "Unknown error"
                completion(.success("❌ OpenAI error:\n\(raw)"))
            }


        }.resume()
    }
}
