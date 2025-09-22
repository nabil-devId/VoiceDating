//
//  TurnCardView.swift
//  VoiceDating
//
//  Created by Ahmad Nabil on 22/09/25.
//

import SwiftUI

struct TurnCardView: View {
    let name: String
    let age: Int
    let question: String

    // background gradient (pass two or three colors)
    let gradient: LinearGradient

    var showBadge: Bool = false
    var badgeText: String = "They made a move!"

    var showBell: Bool = false

    var body: some View {
        ZStack(alignment: .topLeading) {
            RoundedRectangle(cornerRadius: 28, style: .continuous)
                .fill(gradient)
                .overlay(bottomVignette)
                .shadow(color: .black.opacity(0.35), radius: 22, x: 0, y: 16)

            Text("Tap to answer")
                .font(.system(.title3, design: .rounded).weight(.semibold))
                .foregroundStyle(.white.opacity(0.55))
                .shadow(color: .black.opacity(0.5), radius: 3, y: 1)
                .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .center)
                .padding(.bottom, 40)

            if showBadge {
                HStack {
                    HStack(spacing: 8) {
                        Text(badgeText)
                            .font(.system(size: 14, weight: .semibold, design: .rounded))
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 14).padding(.vertical, 8)
                    .background(.black, in: Capsule())
                }
                .padding(.top, 16)
                .frame(maxWidth: .infinity, alignment: .top)
            }

            if showBell {
                Circle()
                    .fill(.black)
                    .overlay {
                        Text("📣")
                            .font(.system(size: 18, weight: .bold))
                    }
                    .frame(width: 44, height: 44)
                    .padding(.top, 18)
                    .padding(.leading, 18)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }

            VStack(alignment: .center, spacing: 8) {
                Text("\(name), \(age)")
                    .font(.system(size: 28, weight: .heavy, design: .rounded))
                    .foregroundStyle(.white)
                    .shadow(color: .black.opacity(0.8), radius: 8, y: 2)

                Text(question)
                    .font(.system(size: 18, weight: .regular, design: .rounded))
                    .foregroundStyle(AppColor.textPurple)
                    .multilineTextAlignment(.center)
                    .lineSpacing(2)
                    .frame(maxWidth: .infinity, alignment: .center)
            }
            .padding(.horizontal, 24)
            .padding(.bottom, 56)
            .frame(maxHeight: .infinity, alignment: .bottom)
        }
        .frame(width: 300, height: 420)
        .contentShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
    }

    private var bottomVignette: some View {
        LinearGradient(
            colors: [Color.black.opacity(0.000001), AppColor.bgPrimary],
            startPoint: .top, endPoint: .bottom
        )
        .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
    }
}

#if DEBUG
#Preview {
    ScrollView(.horizontal, showsIndicators: false) {
        HStack(spacing: 20) {
            TurnCardView(
                name: "Amanda", age: 22,
                question: "What is your most favorite childhood memory?",
                gradient: LinearGradient(
                    colors: [Color.green, Color.purple],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                ),
                showBadge: false, showBell: false
            )

            TurnCardView(
                name: "Malte", age: 31,
                question: "What is the most important quality in friendships to you?",
                gradient: LinearGradient(
                    colors: [Color.brown.opacity(0.9), Color.orange.opacity(0.7)],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                ),
                showBadge: true, badgeText: "📣 They made a move!",
                showBell: false
            )
            
            TurnCardView(
                name: "Malte", age: 31,
                question: "What is the most important quality in friendships to you?",
                gradient: LinearGradient(
                    colors: [Color.brown.opacity(0.9), Color.orange.opacity(0.7)],
                    startPoint: .topLeading, endPoint: .bottomTrailing
                ),
                showBadge: false, badgeText: "📣 They made a move!",
                showBell: true
            )
        }
        .padding()
        .background(Color.black.ignoresSafeArea())
    }
}
#endif
