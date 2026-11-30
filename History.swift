//
//  History.swift
//  PillPal
//
//  Created by Gaming Space on 24/11/2026.
//

import SwiftUI

struct HistoryView: View {

    var body: some View {

        List {

            Section("Today") {

                Label(
                    "Panadol - Taken",
                    systemImage: "checkmark.circle.fill"
                )
                .foregroundColor(.green)

                Label(
                    "Vitamin D - Taken",
                    systemImage: "checkmark.circle.fill"
                )
                .foregroundColor(.green)
            }

            Section("Yesterday") {

                Label(
                    "Amoxicillin - Missed",
                    systemImage: "xmark.circle.fill"
                )
                .foregroundColor(.red)

                Label(
                    "Vitamin D - Taken",
                    systemImage: "checkmark.circle.fill"
                )
                .foregroundColor(.green)
            }
        }
        .navigationTitle("History")
    }
}

#Preview {

    NavigationStack {

        HistoryView()
    }
}
