//
//  ScreenshotsView.swift
//  PayWall-StoreKit
//
//  Created by Kavindu Dissanayake on 10/21/25.
//

import SwiftUI

/// IAP View Images
enum IAPImage: String, CaseIterable {
    /// Raw value represents the asset image
    case one = "IAP1"
    case two = "IAP2"
    case three = "IAP3"
    case four = "IAP4"
}

/// Screenshots View Component
struct ScreenshotsView: View {
    let content: [IAPImage]
    let offset: CGFloat
    
    init(_ content: [IAPImage], offset: CGFloat) {
        self.content = content
        self.offset = offset
    }
    
    var body: some View {
        ScrollView(.vertical) {
            VStack(spacing: 10) {
                ForEach(content.indices, id: \.self) { index in
                    Image(content[index].rawValue)
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                }
            }
            .offset(y: offset)
        }
        .scrollDisabled(true)
        .scrollIndicators(.hidden)
        .rotationEffect(.init(degrees: -30), anchor: .bottom)
        .scrollClipDisabled()
    }
}

#Preview {
    ScreenshotsView([.one, .two, .three], offset: -200)
        .frame(width: 200, height: 400)
        .environment(\.colorScheme, .dark)
}
