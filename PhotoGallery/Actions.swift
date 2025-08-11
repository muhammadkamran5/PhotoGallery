//
//  Actions.swift
//  PhotoGallery
//
//  Created by Zeeshan-Hazelsoft on 08/08/2025.
//
import SwiftUI

struct Actions: View {
	// 3 closures passed from parent, each returns Void and takes no params
	let onUpload: () -> Void
	let onCapture: () -> Void
	let onDocuments : () -> Void
	
	var body: some View {
		HStack {
			Button(action: {
				onUpload()
			}) {
				HStack {
					Image(systemName: "square.and.arrow.up")
					Text("Upload")
				}
			}
			
			Spacer()
			
			Button(action: {
				onCapture()
			}) {
				HStack {
					Image(systemName: "camera")
					Text("Capture")
				}
			}
			
			Spacer()
			
			Button(action: {
				onDocuments()
			}) {
				HStack {
					Image(systemName: "doc.fill")
					Text("Documents")
				}
			}
		}
		.padding(.horizontal)
	}
}
