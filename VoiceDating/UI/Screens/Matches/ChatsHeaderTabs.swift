//
//  ChatsHeaderTabs.swift
//  VoiceDating
//
//  Created by Ahmad Nabil on 22/09/25.
//

import SwiftUI

struct ChatsHeaderTabs: View {
    enum Tab { case chats, pending }
    var active: Tab
    var subtitle: String = "The ice is broken. Time to hit it off"
    var onSelect: (Tab) -> Void = { _ in }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 22) {
                tabLabel("Chats", isActive: active == .chats)
                    .onTapGesture { onSelect(.chats) }
                tabLabel("Pending", isActive: active == .pending)
                    .onTapGesture { onSelect(.pending) }
            }

            Rectangle()
                .fill(.white.opacity(0.2))
                .frame(height: 1)
                .overlay(
                    GeometryReader { geo in
                        let half = geo.size.width / 2
                        RoundedRectangle(cornerRadius: 2)
                            .fill(.white)
                            .frame(width: 56, height: 2)
                            .offset(x: active == .chats ? 0 : half)
                            .animation(.easeOut(duration: 0.25), value: active)
                    }
                )

            Text(subtitle)
                .italic()
                .font(.system(size: 16))
                .foregroundStyle(AppColor.textSecondary)
        }
    }

    private func tabLabel(_ title: String, isActive: Bool) -> some View {
        Text(title)
            .font(.system(size: 28, weight: isActive ? .heavy : .bold, design: .rounded))
            .foregroundStyle(isActive ? .white : .white.opacity(0.35))
    }
}
