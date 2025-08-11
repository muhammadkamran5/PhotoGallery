//
//  DocumentPicker.swift
//  PhotoGallery
//
//  Created by Zeeshan-Hazelsoft on 11/08/2025.
//

import SwiftUI
import UniformTypeIdentifiers
import MobileCoreServices


struct DocumentPicker : UIViewControllerRepresentable {
	var onComplete: (URL?) -> Void
	func makeCoordinator() -> Coordinator {
		Coordinator(self)
	}
	
	func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
		let picker = UIDocumentPickerViewController(forOpeningContentTypes: [.pdf], asCopy: true)
		picker.delegate = context.coordinator
		picker.allowsMultipleSelection = false
		picker.modalPresentationStyle = .formSheet
		return picker
	}
	
	func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) { }
	
	class Coordinator: NSObject, UIDocumentPickerDelegate {
		var parent: DocumentPicker
		
		init(_ parent: DocumentPicker) {
			self.parent = parent
		}
		func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
			guard let url = urls.first else {
				controller.dismiss(animated: true)
				return
			}
			self.parent.onComplete(url)
			controller.dismiss(animated: true)
		}
	}
}
