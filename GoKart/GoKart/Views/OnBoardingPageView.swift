//
//  OnBoardingPageView.swift
//  GoKart
//
//  Created by Naresh Kumar on 30/12/25.
//

import SwiftUI

struct OnBoardingPageView: View {
    let page : OnBoardingPage
    var body: some View {
        VStack(spacing: 20){
            Image(page.image)
                .resizable()
                .scaledToFit()
                .frame(height: 250)
            
            Text(page.title)
                .font(.largeTitle)
                .bold()

            Text(page.description)
                .font(.body)
                .foregroundColor(.gray)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
    }
}
