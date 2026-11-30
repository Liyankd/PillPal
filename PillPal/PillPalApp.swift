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

            WelcomeView()
                .environmentObject(appData)
        }
    }
}

