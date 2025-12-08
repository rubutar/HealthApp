//
//  WatchSessionManager.swift
//  HealthApp
//
//  Created by Rudi Butarbutar on 08/12/25.
//

import Foundation
import WatchConnectivity
import Combine
import WidgetKit

final class WatchSessionManager: NSObject, ObservableObject, WCSessionDelegate {
    static let shared = WatchSessionManager()
    
    @Published var currentHRV: Int? = nil
    
    private override init() {
        super.init()
        if WCSession.isSupported() {
            let session = WCSession.default
            session.delegate = self
            session.activate()
        }
    }
    
    
    func session(_ session: WCSession,
                 activationDidCompleteWith activationState: WCSessionActivationState,
                 error: (any Error)?) {
        print("Watch WCSession activation: \(activationState.rawValue), error: \(String(describing: error))")
    }
    

    func session(_ session: WCSession,
                 didReceiveMessage message: [String : Any]) {
        if let hrv = message["hrv"] as? Int {
            handleIncomingHRV(hrv)
        }
    }
    
    func session(_ session: WCSession,
                 didReceiveApplicationContext applicationContext: [String : Any]) {
        if let hrv = applicationContext["hrv"] as? Int {
            handleIncomingHRV(hrv)
        }
    }
        
    private func handleIncomingHRV(_ hrv: Int) {
        DispatchQueue.main.async {
            self.currentHRV = hrv
        }

        guard let defaults = UserDefaults(suiteName: "group.hrv.app") else {
            print("Watch: FAILED to get UserDefaults for App Group")
            return
        }

        defaults.set(hrv, forKey: "latestHRV")
        print("Watch: saved latestHRV =", hrv)

        WidgetCenter.shared.reloadTimelines(ofKind: "HRVComplication")
    }
}
