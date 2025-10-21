//
//  CustomMarketingView.swift
//  PayWall-StoreKit
//
//  Created by Kavindu Dissanayake on 10/21/25.
//

import SwiftUI

/// Enhanced Custom Marketing View with dynamic content and better animations
struct CustomMarketingView: View {
    @State private var animateScreenshots = false
    
    var body: some View {
        VStack(spacing: 15) {
            /// App Screenshots View with animation
            HStack(spacing: 25) {
                ScreenshotsView([.one, .two, .three], offset: -200)
                    .opacity(animateScreenshots ? 1 : 0)
                    .offset(x: animateScreenshots ? 0 : -50)
                
                ScreenshotsView([.four, .one, .two], offset: -350)
                    .opacity(animateScreenshots ? 1 : 0)
                    .offset(x: animateScreenshots ? 0 : -30)
                
                ScreenshotsView([.two, .three, .one], offset: -250)
                    .opacity(animateScreenshots ? 1 : 0)
                    .offset(x: animateScreenshots ? 0 : -20)
                    .overlay(alignment: .trailing) {
                        ScreenshotsView([.four, .two, .one], offset: -150)
                            .visualEffect { content, proxy in
                                content
                                    .offset(x: proxy.size.width + 25)
                            }
                    }
            }
            .frame(maxHeight: .infinity)
            .offset(x: 20)
            /// Enhanced Progress Blur Mask with gradient
            .mask {
                LinearGradient(colors: [
                    .white,
                    .white.opacity(0.9),
                    .white.opacity(0.7),
                    .white.opacity(0.4),
                    .clear
                ], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
                .padding(.bottom, -40)
            }
            
            /// Enhanced App Information with animations
            VStack(spacing: 8) {
                Text(AppConfiguration.appName)
                    .font(.title2)
                    .fontWeight(.semibold)
                    .opacity(animateScreenshots ?
                             1 : 0)
                    .offset(y: animateScreenshots ? 0 : 20)
                
                Text("Premium Membership")
                    .font(.largeTitle.bold())
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .opacity(animateScreenshots ? 1 : 0)
                    .offset(y: animateScreenshots ? 0 : 20)
                
                Text(AppConfiguration.appDescription)
                    .font(.callout)
                    .multilineTextAlignment(.center)
                    .lineLimit(3)
                    .fixedSize(horizontal: false, vertical: true)
                    .opacity(animateScreenshots ? 1 : 0)
                    .offset(y: animateScreenshots ? 0 : 20)
                
                /// Premium Features List
                VStack(alignment: .leading, spacing: 4) {
                    ForEach(AppConfiguration.premiumFeatures.prefix(3), id: \.self) { feature in
                        HStack(spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.green)
                                .font(.caption)
                            
                            Text(feature)
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.9))
                        }
                    }
                }
                .padding(.top, 8)
                .opacity(animateScreenshots ? 1 : 0)
                .offset(y: animateScreenshots ? 0 : 20)
            }
            .foregroundStyle(.white)
            .padding(.top, 15)
            .padding(.bottom, 18)
            .padding(.horizontal, 15)
        }
        .onAppear {
            withAnimation(.easeOut(duration: 0.8).delay(0.2)) {
                animateScreenshots = true
            }
        }
    }
}

#Preview {
    CustomMarketingView()
        .frame(width: 400, height: 600)
        .background(BackdropView())
        .environment(\.colorScheme, .dark)
}
