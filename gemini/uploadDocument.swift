//
//  uploadDocument.swift
//  gemini
//
//  Created by Pankaj Singh on 19/10/25.
//

import SwiftUI
import UIKit
import UniformTypeIdentifiers // Required for file type definitions

// 1. UIViewControllerRepresentable to bridge UIKit's Document Picker
struct DocumentPickerView: UIViewControllerRepresentable {
    
    // State to control when the picker is visible (used with .sheet)
    @Binding var isPresented: Bool
    
    // Closure to handle the selected file's URL
    var onFilePicked: (URL) -> Void
    
    // Define the types of files the user can pick (e.g., .pdf, .image)
    let allowedContentTypes: [UTType] = [.pdf, .image]

    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        // Initialize the picker with the allowed content types
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: allowedContentTypes, asCopy: true)
        
        // Set the delegate to the Coordinator so it can receive events
        picker.delegate = context.coordinator
        picker.allowsMultipleSelection = false
        return picker
    }

    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {
        // Not used for this simple view
    }

    // 2. Make the Coordinator to handle the delegate methods
    func makeCoordinator() -> Coordinator {
        Coordinator(parent: self)
    }

    class Coordinator: NSObject, UIDocumentPickerDelegate {
        var parent: DocumentPickerView

        init(parent: DocumentPickerView) {
            self.parent = parent
        }

        // Called when the user successfully selects files
        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            // Dismiss the SwiftUI sheet
            parent.isPresented = false

            // Pass the first selected URL back to the parent view
            if let url = urls.first {
                // To safely access the file, you must start accessing its security scope
                // which is often necessary when dealing with files outside the app sandbox.
                let success = url.startAccessingSecurityScopedResource()
                
                parent.onFilePicked(url)
                
                if success {
                    url.stopAccessingSecurityScopedResource()
                }
            }
        }

        // Called when the user cancels the picker
        func documentPickerWasCancelled(_ controller: UIDocumentPickerViewController) {
            // Dismiss the SwiftUI sheet
            parent.isPresented = false
        }
    }
}
