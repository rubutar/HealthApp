//
//  ContentView.swift
//  HealthApp
//
//  Created by Rudi Butarbutar on 07/12/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var sessionmanager = PhoneSessionManager.shared
    
    var body: some View {
        VStack {
            Text("HRV Starter")
                .font(.title)
                .bold()
            if let value = sessionmanager.lastSentHRV {
                Text("Last sent HRV: \(value) ms")
            } else {
                Text("No HRV sent yet")
                    .foregroundStyle(.secondary)
            }
            
            Button("Send Dummy HRV to Watch") {
                sessionmanager.sendDummyHRV()
            }
            .buttonStyle(.borderedProminent)
        }
    }
}

#Preview {
    ContentView()
}

