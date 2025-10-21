# PayWall-StoreKit

A comprehensive iOS subscription paywall implementation using StoreKit 2, built with SwiftUI and following MVVM architecture patterns.

## 🚀 **Project Overview**

This project demonstrates a production-ready subscription paywall system with:
- **StoreKit 2 Integration** - Modern subscription management
- **MVVM Architecture** - Clean separation of concerns
- **SwiftUI Interface** - Modern, responsive UI design
- **Professional Folder Structure** - Scalable code organization
- **Comprehensive Error Handling** - Robust user experience
- **Debugging & Monitoring** - Easy troubleshooting and maintenance

## 📁 Folder Organization

This project follows iOS development best practices with a clean, modular architecture.

### 🏗️ **App/**
- `PayWall_StoreKitApp.swift` - Main app entry point and configuration

### 🧠 **Core/**
Contains the business logic and data management layer.

#### **Core/Managers/**
- `SubscriptionManager.swift` - Handles all StoreKit operations and subscription state

#### **Core/ViewModels/**
- `SubscriptionViewModel.swift` - MVVM ViewModel for subscription-related UI logic

#### **Core/Models/**
- *(Future: Subscription models, Product models, etc.)*

### 🎨 **UI/**
Contains all user interface related components.

#### **UI/Views/**
- `ContentView.swift` - Main content view with subscription store
- `CustomMarketingView.swift` - Marketing header with animations and features

#### **UI/Components/**
- `BackdropView.swift` - Background view with blur effects
- `ScreenshotsView.swift` - Reusable screenshot display component

#### **UI/Styles/**
- `CustomSubscriptionStyle.swift` - Custom subscription store styling

### 📦 **Resources/**
Contains app resources and configuration files.

#### **Resources/Configuration/**
- `AppConfiguration.swift` - Centralized app settings and constants
- `Subscription.storekit` - StoreKit configuration file *(moved to root for proper loading)*

### 🖼️ **Assets.xcassets/**
- App icons, images, and color sets

## 🔧 **Recent Fixes & Improvements**

### ✅ **StoreKit Issues Resolved**
- **Fixed StoreKit Configuration Loading** - Moved `Subscription.storekit` to root directory
- **Resolved Auto-Renewable Subscription Error** - Properly configured all subscription products
- **Fixed Infinite Loading Bug** - Implemented timeout mechanism and improved loading logic
- **Enhanced Error Handling** - Added comprehensive debugging and user feedback

### 🛠️ **Technical Improvements**
- **Robust Loading Logic** - Prevents infinite loading with timeout fallback
- **Enhanced Debugging** - Added console logging for StoreKit operations
- **Better Error Management** - Comprehensive error handling and user feedback
- **Improved User Experience** - Smooth loading with proper status indicators

## 🏛️ **Architecture Overview**

```
┌─────────────────┐
│   UI Layer      │ ← Views, Components, Styles
├─────────────────┤
│   Core Layer    │ ← ViewModels, Managers, Models
├─────────────────┤
│   Resources     │ ← Configuration, Assets
└─────────────────┘
```

## 📋 **File Responsibilities**

- **App**: Application lifecycle and entry point
- **Core/Managers**: Business logic and external service integration
- **Core/ViewModels**: UI state management and user interaction handling
- **Core/Models**: Data structures and business entities
- **UI/Views**: Main screen compositions
- **UI/Components**: Reusable UI elements
- **UI/Styles**: Custom styling and theming
- **Resources/Configuration**: App settings and external configurations

## ✨ **Key Features**

### 🛒 **Subscription Management**
- **Three-Tier Subscription System**: Weekly, Monthly, and Yearly options
- **Auto-Renewable Subscriptions**: Properly configured with StoreKit 2
- **Purchase Flow**: Complete purchase and restore functionality
- **Subscription Status Monitoring**: Real-time subscription state tracking

### 🎨 **User Interface**
- **Modern SwiftUI Design**: Clean, responsive interface
- **Animated Screenshots**: Engaging visual presentation
- **Custom Marketing Content**: Dynamic feature highlights
- **Responsive Layout**: Adapts to different screen sizes
- **Dark Theme**: Optimized for dark mode experience

### 🔧 **Technical Features**
- **MVVM Architecture**: Clean separation of concerns
- **Async/Await**: Modern Swift concurrency
- **Error Handling**: Comprehensive error management
- **Debugging Support**: Extensive logging and monitoring
- **Timeout Protection**: Prevents infinite loading states

## 🚀 **Getting Started**

### **Prerequisites**
- Xcode 15.0+
- iOS 18.0+
- Swift 5.9+

### **Setup Instructions**
1. Clone the repository
2. Open `PayWall-StoreKit.xcodeproj` in Xcode
3. Update `AppConfiguration.swift` with your:
   - Product IDs
   - Subscription Group ID
   - Terms of Service URL
   - Privacy Policy URL
4. Configure your `Subscription.storekit` file
5. Build and run on simulator or device

### **Configuration**
Update the following in `AppConfiguration.swift`:
```swift
static var productIDs: [String] {
    return ["your_weekly_id", "your_monthly_id", "your_yearly_id"]
}

static let subscriptionGroupID = "YOUR_SUBSCRIPTION_GROUP_ID"
static let termsOfServiceURL = "https://your-domain.com/terms"
static let privacyPolicyURL = "https://your-domain.com/privacy"
```

## 📱 **Usage**

### **Testing Subscriptions**
1. Use StoreKit Testing in Xcode
2. Configure test products in `Subscription.storekit`
3. Test purchase flows in simulator
4. Monitor console logs for debugging

### **Production Deployment**
1. Configure real product IDs in App Store Connect
2. Update URLs to production endpoints
3. Test with sandbox accounts
4. Submit for App Store review

## 🎯 **Benefits of This Structure**

1. **Separation of Concerns**: Clear boundaries between UI, business logic, and data
2. **Scalability**: Easy to add new features without cluttering
3. **Maintainability**: Related files are grouped together
4. **Team Collaboration**: Clear structure for multiple developers
5. **Testing**: Easy to locate and test specific components
6. **Reusability**: Components can be easily reused across the app
7. **Production Ready**: Robust error handling and user experience
8. **Debugging Friendly**: Comprehensive logging and monitoring

## 🔍 **Troubleshooting**

### **Common Issues & Solutions**

#### **StoreKit Configuration Issues**
- **Problem**: "Subscription store should include at least one auto-renewable subscription"
- **Solution**: Ensure `Subscription.storekit` is in the root directory and contains proper subscription products

#### **Infinite Loading**
- **Problem**: App stuck in loading state
- **Solution**: Implemented timeout mechanism - app will show content after 10 seconds maximum

#### **Product Loading Failures**
- **Problem**: Products not loading from App Store
- **Solution**: Check console logs for detailed error messages and verify product IDs

### **Debugging Tips**
- Monitor Xcode console for detailed StoreKit operation logs
- Use StoreKit Testing for development and testing
- Check subscription status in Settings > [Your Name] > Subscriptions

## 📊 **Project Status**

### ✅ **Completed Features**
- [x] StoreKit 2 integration
- [x] MVVM architecture implementation
- [x] Professional folder structure
- [x] Subscription product configuration
- [x] Purchase and restore functionality
- [x] Error handling and user feedback
- [x] Loading state management
- [x] Debugging and monitoring
- [x] Responsive UI design
- [x] Dark theme support

### 🚀 **Ready for Production**
This project is production-ready and includes:
- Comprehensive error handling
- Robust loading mechanisms
- Professional code organization
- Extensive debugging support
- Modern SwiftUI implementation
- StoreKit 2 best practices

## 📝 **License**

Created by Kavindu Dissanayake on 10/21/25

## 🤝 **Contributing**

This project serves as a reference implementation for iOS subscription paywalls. Feel free to use it as a starting point for your own projects or contribute improvements.

## 📚 **Resources**

- [StoreKit 2 Documentation](https://developer.apple.com/documentation/storekit)
- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
- [App Store Connect Help](https://developer.apple.com/help/app-store-connect/)
