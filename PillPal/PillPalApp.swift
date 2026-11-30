//
//  PillPalApp.swift
//  PillPal
//
//  Created by Gaming Space on 24/11/2026.
//

import SwiftUI

@main
struct PillPalApp: App {

    @StateObject var appData = AppData()

    var body: some Scene {

        WindowGroup {

            // CHANGED: show the Welcome screen until the user registers or
            // signs in, then show the tab bar instead.
            if appData.isSignedIn {

                MainTabView()
                    .environmentObject(appData)

            } else {

                WelcomeView()
                    .environmentObject(appData)
            }
        }
    }
}
