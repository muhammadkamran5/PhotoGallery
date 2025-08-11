//
//  ContentView.swift
//  PhotoGallery
//
//  Created by Zeeshan-Hazelsoft on 08/08/2025.
//

import SwiftUI

struct ContentView: View {
	@State var image : UIImage?
	@State var showPicker : Bool = false
	@State var showDocumentPicker : Bool = false
	@State var showCameraPicker : Bool = false
	var body: some View {
		VStack {
			Spacer()
			if image == nil {
				ZStack {
					RoundedRectangle(cornerRadius: 16)
						.fill(Color.gray)
						.frame(width: 300, height: 300)
					Image(systemName: "photo.fill")
						.resizable()
						.scaledToFit()
						.frame(width: 70, height: 70)
						.foregroundColor(.white)
				}
			}else{
				ZStack{
					RoundedRectangle(cornerRadius: 16)
						.frame(width: 300, height: 300)
					Image(uiImage: image!)
						.resizable()
						.scaledToFit()
						.frame(width: 300 , height: 300)
				}
			}
			
			Spacer()
			Actions(
				onUpload: {
					showPicker = !showPicker
				},
				onCapture: {
					showCameraPicker = !showCameraPicker
				},
				onDocuments: {
					showDocumentPicker = !showDocumentPicker
				}
			)
			
		}
		.padding().sheet(isPresented: $showPicker ){
			PhotoPicker{
				image = $0
			}
		}.sheet(isPresented: $showDocumentPicker){
			DocumentPicker{
				print("HELLO" , $0?.absoluteString ?? "")
			}
		}.sheet(isPresented: $showCameraPicker){
			CameraPicker{
				image = $0
			}
		}
	}
}

#Preview {
	ContentView()
}
