//
//  AppConfiguration.swift
//  PayWall-StoreKit
//
//  Created by Kavindu Dissanayake on 10/21/25.
//

import Foundation

/// App configuration and constants
struct AppConfiguration {
    
    // MARK: - App Information
    static let appName = "PayWall Pro"
    static let appDescription = "Unlock premium features and enjoy an ad-free experience with unlimited access to all content."
    
    // MARK: - Subscription Configuration
    static let productIDs = ["pro_weekly", "pro_monthly", "pro_yearly"]
    static let subscriptionGroupID = "4205BB53"
    
    // MARK: - URLs
    static let privacyPolicyURL = "https://your-app.com/privacy"
    static let termsOfServiceURL = "https://your-app.com/terms"
    static let supportURL = "https://your-app.com/support"
    
    // MARK: - Features
    static let premiumFeatures = [
        "Unlimited access to all content",
        "Ad-free experience",
        "Premium support",
        "Early access to new features",
        "Cloud sync across devices"
    ]
    
    // MARK: - UI Configuration
    static let animationDuration: Double = 0.35
    static let loadingTimeout: TimeInterval = 30
    
    // MARK: - Analytics
    static let enableAnalytics = true
    static let enableCrashReporting = true
}
