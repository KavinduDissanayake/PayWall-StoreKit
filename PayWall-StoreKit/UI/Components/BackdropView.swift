//
//  BackdropView.swift
//  PayWall-StoreKit
//
//  Created by Kavindu Dissanayake on 10/21/25.
//

import SwiftUI

/// Backdrop View
struct BackdropView: View {
    var body: some View {
        GeometryReader {
            let size = $0.size
            
            /// This is a Dark image, but you can use your own image as per your needs!
            Image("IAP1")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: size.width, height: size.height)
                .scaleEffect(1.5)
                .blur(radius: 70, opaque: true)
                .overlay {
                    Rectangle()
                        .fill(.black.opacity(0.2))
                }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    BackdropView()
        .environment(\.colorScheme, .dark)
}
