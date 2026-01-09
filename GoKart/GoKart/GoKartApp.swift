//
//  GoKartApp.swift
//  GoKart
//
//  Created by Naresh Kumar on 30/12/25.
//

import SwiftUI

@main
struct GoKartApp: App {
    @AppStorage("hasSeenOnboarding") var hasSeenOnboarding = false
    @StateObject private var cartVM = CartViewModel()
    var body: some Scene {
        WindowGroup {
            if(hasSeenOnboarding){
                ContentView()
                    .environmentObject(cartVM)
            }else{
                OnBoardingView()
            }
        }
        .environment(\.colorScheme, .light)
    }
}
