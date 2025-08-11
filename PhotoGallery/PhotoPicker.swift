import SwiftUI
import PhotosUI

struct PhotoPicker: UIViewControllerRepresentable {
	
	var onComplete: (UIImage?) -> Void
	
	func makeCoordinator() -> Coordinator {
		Coordinator(self)
	}
	
	func makeUIViewController(context: Context) -> PHPickerViewController {
		var pickerConfig = PHPickerConfiguration()
		pickerConfig.filter = .images
		pickerConfig.selectionLimit = 1
		
		let picker = PHPickerViewController(configuration: pickerConfig)
		picker.delegate = context.coordinator
		return picker
	}
	
	func updateUIViewController(_ uiViewController: PHPickerViewController, context: Context) { }
	
	class Coordinator: NSObject, PHPickerViewControllerDelegate {
		var parent: PhotoPicker
		
		init(_ parent: PhotoPicker) {
			self.parent = parent
		}
		
		func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
			picker.dismiss(animated: true)
			
			if let provider = results.first?.itemProvider {
				if provider.canLoadObject(ofClass: UIImage.self) {
					provider.loadObject(ofClass: UIImage.self) { image, error in
						if let error = error {
							print("Error loading image: \(error.localizedDescription)")
							self.parent.onComplete(nil)
							return
						}
						
						if let selectedImage = image as? UIImage {
							DispatchQueue.main.async {
								self.parent.onComplete(selectedImage)
							}
						} else {
							print("Could not cast loaded object to UIImage")
							self.parent.onComplete(nil)
						}
					}
				}
			}
			
		}
	}
}
