//
//  AppData.swift
//  PillPal
//
//  Created by Gaming Space on 24/11/2026.
//

import SwiftUI

class AppData: ObservableObject {

    @Published var userName = ""

    @Published var age = ""

    @Published var condition = ""

    @Published var email = ""

    @Published var caregiverEmail = ""

    @Published var medications: [Medication] = []
}
