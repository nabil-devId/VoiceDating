//
//  MainTabView.swift
//  VoiceDating
//
//  Created by Ahmad Nabil on 22/09/25.
//
import SwiftUI

struct MainTabView: View {
    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = UIColor(AppColor.barColor)

        let item = UITabBarItemAppearance()

        let badgeText: [NSAttributedString.Key: Any] = [.foregroundColor: UIColor(AppColor.bgPrimary)]
        item.normal.badgeTextAttributes = badgeText
        item.selected.badgeTextAttributes = badgeText

        item.normal.badgeBackgroundColor = UIColor(AppColor.accentPurple)
        item.selected.badgeBackgroundColor = UIColor(AppColor.accentPurple)

        appearance.stackedLayoutAppearance = item
        appearance.inlineLayoutAppearance = item
        appearance.compactInlineLayoutAppearance = item

        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
        
        
        
        
    }
    var body: some View {
        TabView(selection: .constant(2)) {
            Tab("Cards", image: "poker-cards", value: 0) {
                CardsView()
            }.badge(10)
            Tab("Bonfire", image: "bon-fire", value: 1) {
                BonfireView()
            }
            Tab("Matches", image: "matches", value: 2) {
                MatchesView()
            }
            Tab("Profile", image: "profile", value: 3) {
                ProfileView()
            }
        }
        .tint(AppColor.accentPurple)
        .background(AppColor.bgPrimary)
    }
}


struct PlaceholderScreen: View {
  let title: String
  var body: some View {
    ZStack {
      AppColor.bgPrimary.ignoresSafeArea()
      Text(title)
        .font(.title)
        .foregroundStyle(AppColor.textPrimary)
    }
  }
}
