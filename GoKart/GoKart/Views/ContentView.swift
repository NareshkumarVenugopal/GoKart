//
//  HomeView.swift
//  GoKart
//
//  Created by Naresh Kumar on 30/12/25.
//

import SwiftUI

//struct ContentView: View {
//  let items = ["Apple", "Banana", "Cherry"]
//
//  var body: some View {
//    List {
//      ForEach(items, id: \.self) { item in
//        Text(item)
//      }
//    }
//  }
//}

struct ContentView: View {
    @State private var searchText = ""
    var body: some View {
        BottomTabView()
    }
}

struct SearchBarView: View {
    @State private var searchText = ""
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundColor(.gray)
            TextField("Search", text: $searchText)
            if !searchText.isEmpty {
                Button {
                    searchText = ""
                } label: {
                    Image(systemName: "xmark.circle.fill")
                        .foregroundColor(.gray)
                }
            }
            Button {
                print("Filter tapped")
            } label: {
                Image(systemName: "slider.horizontal.3")
                    .foregroundColor(.gray)
            }
        }
        .padding(12)
        .background(Color(.systemGray6))
        .cornerRadius(14)
        .padding(.horizontal)
    }
}

struct BottomTabView : View{
    @State private var selectedTab: Constants.TAB = .HOME
    var body : some View{
        TabView{
            HomeView(isActive: selectedTab == .HOME)
                .tabItem{
                    Image(systemName: "house.fill")
                    Text("Home")
                }
            CartView()
                .tabItem{
                    Image(systemName: "cart.fill")
                    Text("Orders")
                }
            ProfileView()
                .tabItem{
                    Image(systemName: "person.fill")
                    Text("Profile")
                }
        }
    }
}

struct HomeView_Preview : PreviewProvider{
    static var previews: some View{
        ContentView()
    }
}
