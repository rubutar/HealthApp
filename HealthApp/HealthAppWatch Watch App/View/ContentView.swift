//
//  ContentView.swift
//  HealthAppWatch Watch App
//
//  Created by Rudi Butarbutar on 08/12/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var watchSession = WatchSessionManager.shared
    
    var body: some View {
        VStack {
            Text("HRV Starter")
                .font(.headline)
            
            if let hrv = watchSession.currentHRV {
                Text("Current HRV: ")
                Text("\(hrv) ms")
                    .font(.title2)
                    .bold()
            } else {
                Text("Waiting for HRV...")
                    .foregroundStyle(.secondary)
            }
        }
    }
}

#Preview {
    ContentView()
}
