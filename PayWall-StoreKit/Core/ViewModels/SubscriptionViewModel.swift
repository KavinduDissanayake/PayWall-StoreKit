//
//  SubscriptionViewModel.swift
//  PayWall-StoreKit
//
//  Created by Kavindu Dissanayake on 10/21/25.
//

import Foundation
import SwiftUI
import StoreKit

/// ViewModel for subscription-related UI logic
@MainActor
class SubscriptionViewModel: ObservableObject {
    @Published var isLoading = false
    @Published var showError = false
    @Published var errorMessage = ""
    @Published var showSuccessMessage = false
    @Published var successMessage = ""
    
    private let subscriptionManager = SubscriptionManager()
    
    /// Handle purchase action
    func handlePurchase(_ product: Product) async {
        await subscriptionManager.purchase(product)
        
        if let error = subscriptionManager.errorMessage {
            showError(error)
        } else if subscriptionManager.hasActiveSubscription {
            showSuccess("Welcome to \(AppConfiguration.appName) Pro!")
        }
    }
    
    /// Handle restore purchases
    func handleRestorePurchases() async {
        await subscriptionManager.restorePurchases()
        
        if let error = subscriptionManager.errorMessage {
            showError(error)
        } else if subscriptionManager.hasActiveSubscription {
            showSuccess("Purchases restored successfully!")
        } else {
            showError("No previous purchases found.")
        }
    }
    
    /// Show error message
    private func showError(_ message: String) {
        errorMessage = message
        showError = true
    }
    
    /// Show success message
    private func showSuccess(_ message: String) {
        successMessage = message
        showSuccessMessage = true
    }
    
    /// Dismiss error alert
    func dismissError() {
        showError = false
        subscriptionManager.clearError()
    }
    
    /// Dismiss success alert
    func dismissSuccess() {
        showSuccessMessage = false
    }
    
    /// Get formatted price for product
    func formattedPrice(for product: Product) -> String {
        return product.displayPrice
    }
    
    /// Get savings percentage for yearly subscription
    func yearlySavingsPercentage() -> Int? {
        guard let monthly = subscriptionManager.products.first(where: { $0.id == "pro_monthly" }),
              let yearly = subscriptionManager.products.first(where: { $0.id == "pro_yearly" }) else {
            return nil
        }
        
        // Convert Decimal to NSDecimalNumber for proper arithmetic
        let monthlyPrice = NSDecimalNumber(decimal: monthly.price)
        let yearlyPrice = NSDecimalNumber(decimal: yearly.price)
        
        // Calculate monthly cost for a year (monthly price * 12)
        let monthlyYearlyCost = monthlyPrice.multiplying(by: NSDecimalNumber(value: 12))
        
        // Calculate savings
        let savings = monthlyYearlyCost.subtracting(yearlyPrice)
        
        // Calculate percentage
        let percentage = savings.dividing(by: monthlyYearlyCost).multiplying(by: NSDecimalNumber(value: 100))
        
        return percentage.intValue > 0 ? percentage.intValue : nil
    }
}
