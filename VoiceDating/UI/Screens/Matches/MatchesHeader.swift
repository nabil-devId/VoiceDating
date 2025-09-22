//
//  MatchesHeader.swift
//  VoiceDating
//
//  Created by Ahmad Nabil on 22/09/25.
//

import SwiftUI

struct MatchesHeader: View {
    var body: some View {
        HStack{
            VStack(alignment: .leading, spacing: Spacing.xs) {
                HStack{
                    Text("Your Turn")
                      .font(AppFont.title(22))
                      .foregroundStyle(AppColor.textPrimary)
                    ZStack {
                        Circle()
                            .frame(width: 16, height: 16)
                            .foregroundStyle(AppColor.accentPurple)
                        Text("7")
                            .bold()
                            .font(.system(size: 10))
                    }
                }
              Text("Make your move, they are waiting 🎵")
                .italic()
                .font(.system(size: 14))
                .foregroundStyle(AppColor.textSecondary)
                
            }
            Spacer()
            ZStack(alignment: .bottom) {
                Image("res_user")
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .frame(width: 100, height: 100)
                    .padding(0)
            }
            
        }
        
      }
}
