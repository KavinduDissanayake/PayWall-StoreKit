//
//  CustomSubscriptionStyle.swift
//  PayWall-StoreKit
//
//  Created by Kavindu Dissanayake on 10/21/25.
//

import SwiftUI
import StoreKit

/// Enhanced custom subscription style with better animations
struct CustomSubscriptionStyle: SubscriptionStoreControlStyle {
    let isSmalliPhone: Bool
    let isLoadingComplete: () -> Void
    
    init(
        isSmalliPhone: Bool,
        isLoadingComplete: @escaping () -> Void = {}
    ) {
        self.isSmalliPhone = isSmalliPhone
        self.isLoadingComplete = isLoadingComplete
    }
    
    func makeBody(configuration: Configuration) -> some View {
        VStack(spacing: 25) {
            if isSmalliPhone {
                CompactPickerSubscriptionStoreControlStyle().makeBody(configuration: configuration)
            } else {
                PagedProminentPickerSubscriptionStoreControlStyle().makeBody(configuration: configuration)
            }
        }
        .offset(y: 12)
        .onAppear(perform: isLoadingComplete)
    }
}
