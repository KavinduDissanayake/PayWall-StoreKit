//
//  ContentView.swift
//  PayWall-StoreKit
//
//  Created by Kavindu Dissanayake on 10/21/25.
//

import SwiftUI
import StoreKit

/// Main Content View with enhanced subscription management
struct ContentView: View {
    @StateObject private var viewModel = SubscriptionViewModel()
    @State private var loadingStatus: (Bool, Bool) = (false, false)
    @State private var loadingTimeout = false
    
    var body: some View {
        GeometryReader {
            let size = $0.size
            let isSmalleriPhone = size.height < 700
            
            VStack(spacing: 0) {
                Group {
                    if isSmalleriPhone {
                        SubscriptionStoreView(productIDs: AppConfiguration.productIDs, marketingContent: {
                            CustomMarketingView()
                        })
                    } else {
                        SubscriptionStoreView(productIDs: AppConfiguration.productIDs, marketingContent: {
                            CustomMarketingView()
                        })
                    }
                }
                .subscriptionStoreControlStyle(
                    CustomSubscriptionStyle(
                        isSmalliPhone: isSmalleriPhone,
                        isLoadingComplete: {
                            loadingStatus.0 = true
                        }
                    ),
                    placement: .scrollView
                )
                .subscriptionStorePickerItemBackground(.ultraThinMaterial)
                .storeButton(.visible, for: .restorePurchases)
                .storeButton(.hidden, for: .policies)
                .onInAppPurchaseStart { product in
                    print("Starting purchase for \(product.displayName)")
                }
                .onInAppPurchaseCompletion { product, result in
                    Task {
                        await viewModel.handlePurchase(product)
                    }
                }
                .subscriptionStatusTask(for: AppConfiguration.subscriptionGroupID) {
                    if let result = $0.value {
                        let premiumUser = !result.filter({ $0.state == .subscribed }).isEmpty
                        print("User Subscribed = \(premiumUser)")
                    }
                    
                    loadingStatus.1 = true
                }
                
                /// Enhanced Privacy Policy & Terms of Service
                HStack(spacing: 3) {
                    Link("Terms of Service", destination: URL(string: AppConfiguration.termsOfServiceURL)!)
                    
                    Text("And")
                        .foregroundColor(.white.opacity(0.7))
                    
                    Link("Privacy Policy", destination: URL(string: AppConfiguration.privacyPolicyURL)!)
                }
                .font(.caption)
                .foregroundColor(.white.opacity(0.8))
                .padding(.bottom, 10)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .geometryGroup()
            .animation(.easeInOut(duration: AppConfiguration.animationDuration), body: { content in
                content
                    .opacity(isLoadingCompleted ? 1 : 0)
            })
            .background(BackdropView())
            .overlay {
                ZStack {
                    if !isLoadingCompleted {
                        VStack(spacing: 16) {
                            ProgressView()
                                .scaleEffect(1.2)
                                .tint(.white)
                            
                            Text("Loading...")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.8))
                            
                            if loadingTimeout {
                                Text("Taking longer than expected")
                                    .font(.caption2)
                                    .foregroundColor(.white.opacity(0.6))
                                    .padding(.top, 4)
                            }
                        }
                    }
                }
                .animation(.easeInOut(duration: AppConfiguration.animationDuration), value: isLoadingCompleted)
            }
        }
        .environment(\.colorScheme, .dark)
        .tint(.white)
        .statusBarHidden()
        .onAppear {
            // Set a timeout to prevent infinite loading
            DispatchQueue.main.asyncAfter(deadline: .now() + 10) {
                if !isLoadingCompleted {
                    loadingTimeout = true
                    // Force completion after timeout
                    loadingStatus = (true, true)
                }
            }
        }
        .alert("Error", isPresented: $viewModel.showError) {
            Button("OK") {
                viewModel.dismissError()
            }
        } message: {
            Text(viewModel.errorMessage)
        }
        .alert("Success", isPresented: $viewModel.showSuccessMessage) {
            Button("OK") {
                viewModel.dismissSuccess()
            }
        } message: {
            Text(viewModel.successMessage)
        }
    }
    
    var isLoadingCompleted: Bool {
        // More lenient loading completion - if either condition is met, show content
        return loadingStatus.0 || loadingStatus.1 || loadingTimeout
    }
}

#Preview {
    ContentView()
}
