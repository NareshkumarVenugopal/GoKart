//
//  OnBoardingView.swift
//  GoKart
//
//  Created by Naresh Kumar on 30/12/25.
//

import SwiftUI

struct OnBoardingView: View {
    @State private var currentPage = 0
    @AppStorage("hasSeenOnboarding") var hasSeenOnboarding = false
    
    let pages = [
        OnBoardingPage(image: "OnBoardingImage_one", title: "Discover", description: "Welcome to GoKart\nExplore Amazing features"),
        OnBoardingPage(image: "OnBoardingImage_two", title: "Connect", description: "Stay connected always"),
        OnBoardingPage(image: "OnBoardingImage_three", title: "Get Started", description: "Let's Begin")
    ]
    var body: some View {
        ZStack{
            Color(.systemBackground)
                .ignoresSafeArea()
            VStack{
                Text("WELCOME TO GoKart")
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                    .font(.system(size: 30, weight: .bold, design: .default))
                    .padding(.top, 20)
                TabView(selection: $currentPage){
                    ForEach(0..<pages.count, id: \.self) { index in
                        OnBoardingPageView(page: pages[index])
                            .tag(index)
                    }
                }
                .tabViewStyle(.page)
                Spacer()
                Button(action: {
                    if currentPage < pages.count - 1 {
                        currentPage += 1
                    } else {
                        hasSeenOnboarding = true
                    }
                }){
                    Text(currentPage == pages.count - 1 ? "Get Started" : "Continue")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .padding(.horizontal)
                }
                .padding(.bottom, 30)
            }
        }

    }
}

struct OnBoardingView_Previews : PreviewProvider{
    static var previews: some View{
        OnBoardingView()
    }
}
