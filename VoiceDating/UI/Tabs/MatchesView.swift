//
//  MatchesView.swift
//  VoiceDating
//
//  Created by Ahmad Nabil on 22/09/25.
//
import SwiftUI

struct MatchesView: View {
    var body: some View {
        ZStack {
            AppColor.bgPrimary.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: Spacing.lg) {
                    
                    MatchesHeader()
                        .padding(.bottom, 6)
                        .zIndex(1)
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: Spacing.xl) {
                            TurnCardView(
                                name: "Amanda", age: 22,
                                question: "What is your most favorite childhood memory?",
                                gradient: LinearGradient(colors: [Color.green, Color.purple],
                                                         startPoint: .topLeading, endPoint: .bottomTrailing)
                            )

                            TurnCardView(
                                name: "Malte", age: 31,
                                question: "What is the most important quality in friendships to you?",
                                gradient: LinearGradient(colors: [Color.brown.opacity(0.9), Color.orange.opacity(0.7)],
                                                         startPoint: .topLeading, endPoint: .bottomTrailing),
                                showBadge: true, badgeText: "📣 They made a move!"
                            )

                            TurnCardView(
                                name: "Malte", age: 31,
                                question: "What is the most important quality in friendships to you?",
                                gradient: LinearGradient(colors: [Color.brown.opacity(0.9), Color.orange.opacity(0.7)],
                                                         startPoint: .topLeading, endPoint: .bottomTrailing),
                                showBell: true
                            )
                        }
                        .contentShape(Rectangle())
                        .padding(.horizontal, 4)
                    }
                    
                    .padding(.bottom, 24)
                    .scrollClipDisabled()
                    .zIndex(0)

                    VStack(alignment: .leading, spacing: 16) {
                        ChatsHeaderTabs(active: .chats)
                        VStack(spacing: 18) {
                            ChatRowView(imageName: "user_jesica", name: "Jessica", badgeText: "● New chat", isVoice: true, voiceDuration: "00:58", timeRight: "6:21 pm", starred: true, isNewChat: true)
                            ChatRowView(imageName: "user_amanda",name: "Amanda", badgeText: "Your move", preview: "Lol I love house music too", timeRight: "6:21 pm")
                            ChatRowView(imageName: "user_sila", name: "Sila", preview: "You: I love the people there tbh, have you been?", timeRight: "Wed", isRead: true)
                            ChatRowView(imageName: "user_marie", name: "Marie", badgeText: "Your move", preview: "Hahaha that’s interesting, it does seem like people here are startin…", timeRight: "6:21 pm", unreadCount: 4)
                        }
                    }
                }
                .padding(.horizontal, Spacing.xl)
                .padding(.top, Spacing.xl)
            }
        }
        .navigationBarHidden(true)
    }
}


