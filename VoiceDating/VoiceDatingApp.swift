//
//  VoiceDatingApp.swift
//  VoiceDating
//
//  Created by Ahmad Nabil on 22/09/25.
//

import SwiftUI

@main
struct VoiceDatingApp: App {
    var body: some Scene {
        WindowGroup {
            MainTabView()
                .environment(\.font, .custom("ProximaNova-Regular", size: 16))
        }
    }
}

#if DEBUG
struct VoiceDatingApp_Previews: PreviewProvider {
    static var previews: some View {
        MainTabView()
    }
}
#endif
