//
//  SubscriptionManager.swift
//  PayWall-StoreKit
//
//  Created by Kavindu Dissanayake on 10/21/25.
//

import Foundation
import StoreKit
import SwiftUI

/// Subscription status enumeration
enum SubscriptionStatus {
    case unknown
    case notSubscribed
    case subscribed
    case expired
    case pending
}

/// Subscription error types
enum SubscriptionError: LocalizedError {
    case productNotFound
    case purchaseFailed(String)
    case verificationFailed
    case networkError
    case userCancelled
    case unknown(Error)
    
    var errorDescription: String? {
        switch self {
        case .productNotFound:
            return "Product not found. Please try again later."
        case .purchaseFailed(let message):
            return "Purchase failed: \(message)"
        case .verificationFailed:
            return "Purchase verification failed. Please contact support."
        case .networkError:
            return "Network error. Please check your connection."
        case .userCancelled:
            return "Purchase was cancelled."
        case .unknown(let error):
            return "An unexpected error occurred: \(error.localizedDescription)"
        }
    }
}

/// Subscription Manager handles all StoreKit operations
@MainActor
class SubscriptionManager: ObservableObject {
    @Published var subscriptionStatus: SubscriptionStatus = .unknown
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var products: [Product] = []
    
    private let productIDs = ["pro_weekly", "pro_monthly", "pro_yearly"]
    private let subscriptionGroupID = "4205BB53"
    
    init() {
        Task {
            await loadProducts()
            await checkSubscriptionStatus()
        }
    }
    
    /// Load available products from App Store
    func loadProducts() async {
        isLoading = true
        errorMessage = nil
        
        print("🛒 Loading products: \(productIDs)")
        
        do {
            let products = try await Product.products(for: productIDs)
            print("✅ Loaded \(products.count) products: \(products.map { $0.id })")
            self.products = products.sorted { $0.price < $1.price }
        } catch {
            print("❌ Failed to load products: \(error)")
            errorMessage = SubscriptionError.unknown(error).errorDescription
        }
        
        isLoading = false
    }
    
    /// Check current subscription status
    func checkSubscriptionStatus() async {
        print("🔍 Checking subscription status for group: \(subscriptionGroupID)")
        
        do {
            let statuses = try await Product.SubscriptionInfo.status(for: subscriptionGroupID)
            print("📊 Subscription statuses: \(statuses.count) found")
            
            let hasActiveSubscription = statuses.contains { status in
                switch status.state {
                case .subscribed, .inGracePeriod, .inBillingRetryPeriod:
                    return true
                case .expired, .revoked:
                    return false
                default:
                    return false
                }
            }
            
            subscriptionStatus = hasActiveSubscription ? .subscribed : .notSubscribed
            print("✅ Subscription status: \(subscriptionStatus)")
        } catch {
            print("❌ Failed to check subscription status: \(error)")
            subscriptionStatus = .unknown
            errorMessage = SubscriptionError.unknown(error).errorDescription
        }
    }
    
    /// Purchase a product
    func purchase(_ product: Product) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let result = try await product.purchase()
            
            switch result {
            case .success(let verification):
                switch verification {
                case .verified(let transaction):
                    await transaction.finish()
                    await checkSubscriptionStatus()
                case .unverified:
                    errorMessage = SubscriptionError.verificationFailed.errorDescription
                }
            case .userCancelled:
                errorMessage = SubscriptionError.userCancelled.errorDescription
            case .pending:
                subscriptionStatus = .pending
            @unknown default:
                errorMessage = SubscriptionError.unknown(NSError(domain: "Unknown", code: -1)).errorDescription
            }
        } catch {
            errorMessage = SubscriptionError.purchaseFailed(error.localizedDescription).errorDescription
        }
        
        isLoading = false
    }
    
    /// Restore previous purchases
    func restorePurchases() async {
        isLoading = true
        errorMessage = nil
        
        do {
            try await AppStore.sync()
            await checkSubscriptionStatus()
        } catch {
            errorMessage = SubscriptionError.unknown(error).errorDescription
        }
        
        isLoading = false
    }
    
    /// Clear error message
    func clearError() {
        errorMessage = nil
    }
    
    /// Get recommended product (usually yearly for best value)
    var recommendedProduct: Product? {
        return products.first { $0.id == "pro_yearly" }
    }
    
    /// Check if user has active subscription
    var hasActiveSubscription: Bool {
        return subscriptionStatus == .subscribed
    }
}
