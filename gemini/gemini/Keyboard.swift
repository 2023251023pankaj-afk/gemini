import SwiftUI
import UniformTypeIdentifiers

struct Keyboard: View {
    
    @State private var text: String = ""
    @State private var isShowingDocumentPicker = false

    let minHeight: CGFloat = 40
    let maxHeight: CGFloat = 150
    
    var body: some View {
        
        VStack(spacing: 0) {
            Rectangle().fill(Color.gray.opacity(2)).frame(height: 1)  // borderrr line 

            HStack(alignment: .bottom, spacing: 5) {
                
             
                Button(action: {
                    
                    isShowingDocumentPicker = true
                }) {
                    Image(systemName: "plus.circle.fill")
                        .resizable().frame(width: 30, height: 30).foregroundColor(.blue)
                }
                .padding(.leading, 10).padding(.bottom, 5)
                
                TextEditor(text: $text)
                    // styling of text)
                    .frame(minHeight: minHeight, maxHeight: maxHeight)
                    .fixedSize(horizontal: false, vertical: true)
                    .background(Color.secondary.opacity(0.1))
                    .cornerRadius(18)
                    .padding(.vertical, 8)
                
                // 3. SEND BUTTON
                Button(action: {
                    print("Sending message: \(text)")
                    text = ""
                }) {
                    // styling of send button
                    Image(systemName: "arrow.up.circle.fill")
                        .resizable().frame(width: 30, height: 30)
                        .foregroundColor(text.isEmpty ? .gray : .blue)
                }
                .padding(.trailing, 10).padding(.bottom, 5)
                .disabled(text.isEmpty)
            }
            .padding(.bottom, 8)
        }
        .background(Color(.systemBackground))
        
    
        .sheet(isPresented: $isShowingDocumentPicker) {
            
            DocumentPickerView(isPresented: $isShowingDocumentPicker) { url in
                
               
                
                print("--- File Selected ---")
                print("Local URL: \(url.path)")
                let filename = url.lastPathComponent
                print("Filename: \(filename)")
                
               
                do {
                    let fileData = try Data(contentsOf: url)
                    print("File size: \(fileData.count) bytes")
                } catch {
                    print("Error reading file data: \(error.localizedDescription)")
                }
                
            }
        }
    }
}
