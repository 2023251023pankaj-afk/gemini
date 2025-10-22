struct GPT5Response: Decodable {
    let output: [GPT5Output]?
}

struct GPT5Output: Decodable {
    let content: [GPT5Content]?
}

struct GPT5Content: Decodable {
    let type: String
    let text: String?
}
