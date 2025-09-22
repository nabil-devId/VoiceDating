//
//  ChatRowView.swift
//  VoiceDating
//
//  Created by Ahmad Nabil on 22/09/25.
//

import SwiftUI

struct ChatRowView: View {
    // Inputs
    var imageName: String? = nil
    var name: String
    var badgeText: String? = nil
    var preview: String? = nil
    var isVoice: Bool = false
    var voiceDuration: String? = nil
    var timeRight: String
    var starred: Bool = false
    var unreadCount: Int? = nil
    var isRead: Bool = false
    var isNewChat: Bool = false
    
    private var isUnread: Bool {
        (unreadCount ?? 0) > 0 || !isRead
    }
    

    var body: some View {
        VStack(spacing: 12) {
            HStack(alignment: .top, spacing: 12) {

                avatar
                    .frame(width: 54, height: 54)
                    .clipShape(Circle())

                VStack(alignment: .leading, spacing: 6) {

                    HStack(spacing: 8) {
                        Text(name)
                            .font(.system(size: 22, weight: .heavy, design: .rounded))
                            .foregroundStyle(.white)

                        if let badge = badgeText {
                            Pill(text: badge, isNewChat: isNewChat)
                        }
                        Spacer(minLength: 0)
                    }

                    if isVoice {
                        HStack(spacing: 10) {
                            Image(systemName: "mic.fill")
                            Image(systemName: "waveform")
                            Text(voiceDuration ?? "")
                        }
                        .font(.system(size: 15, weight: .semibold, design: .rounded))
                        .foregroundStyle(AppColor.accentPurple.opacity(0.7))
                    } else if let preview {
                        Text(preview)
                          .font(.system(size: 17, weight: .regular, design: .rounded))
                          .foregroundStyle(isUnread ? .white.opacity(0.9) : AppColor.textSecondary)
                    }
                }

                VStack(alignment: .trailing, spacing: 10) {
                    
                    HStack {
                        Text(timeRight)
                          .font(.system(size: 15, weight: .semibold, design: .rounded))
                          .foregroundStyle(isUnread ? AppColor.accentPurple.opacity(0.7) : AppColor.textSecondary)
                    }
                    

                    if starred {
                        Circle()
                            .fill(AppColor.accentPurple)
                            .frame(width: 28, height: 28)
                            .overlay(Image(systemName: "star.fill").font(.system(size: 12, weight: .bold)).foregroundStyle(.black))
                    } else if let unread = unreadCount, unread > 0 {
                        Circle()
                            .fill(Color(#colorLiteral(red: 0.62, green: 0.56, blue: 0.95, alpha: 1)))
                            .frame(width: 28, height: 28)
                            .overlay(Text("\(unread)").font(.system(size: 13, weight: .bold, design: .rounded)).foregroundStyle(.black.opacity(0.9)))
                    }
                }
            }

            Rectangle()
                .fill(.white.opacity(0.08))
                .frame(height: 1)
                .padding(.leading, 66)
        }
    }

    private var avatar: some View {
        Group {
            if let name = imageName, !name.isEmpty {
                Image(name).resizable().scaledToFill()
            } else {
                ZStack {
                    Circle().fill(.white.opacity(0.1))
                    Image(systemName: "person.fill")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundStyle(.white.opacity(0.6))
                }
            }
        }
        .overlay(Circle().stroke(.white.opacity(0.06), lineWidth: 1))
        .shadow(color: .black.opacity(0.3), radius: 4, y: 2)
    }
}

private struct Pill: View {
    var text: String
    var isNewChat = false
    var body: some View {
        Text(text)
            .font(.system(size: 13, weight: .semibold, design: .rounded))
            .foregroundStyle(.white)
            .padding(.horizontal, 10).padding(.vertical, 6)
            .background(isNewChat ? AppColor.chatTagColor : AppColor.tagSecondaryColor, in: Capsule())
    }
}


#if DEBUG
#Preview("Chats header + sample rows") {
    ZStack {
        Color.black.ignoresSafeArea()
        VStack(alignment: .leading, spacing: 18) {
            ChatsHeaderTabs(active: .chats)
            ChatRowView(
                imageName: nil,
                name: "Jessica",
                badgeText: "New chat",
                isVoice: true,
                voiceDuration: "00:58",
                timeRight: "6:21 pm",
                starred: true,
                isRead: false
            )
            ChatRowView(
                name: "Amanda",
                badgeText: "Your move",
                preview: "Lol I love house music too",
                timeRight: "6:21 pm",
                isRead: false
            )
            ChatRowView(
                name: "Sila",
                preview: "You: I love the people there tbh, have you been?",
                timeRight: "Weds",
                isRead: true
            )
            ChatRowView(
                name: "Marie",
                badgeText: "Your move",
                preview: "Hahaha that’s interesting, it does seem like people here are startin…",
                timeRight: "6:21 pm",
                unreadCount: 4,
                isRead: false
            )
        }
        .padding()
    }
}
#endif
