//
//  PhoneSessionManager.swift
//  HealthApp
//
//  Created by Rudi Butarbutar on 08/12/25.
//


import Foundation
import WatchConnectivity
import Combine
import WidgetKit

final class PhoneSessionManager: NSObject, ObservableObject, WCSessionDelegate {
    static let shared = PhoneSessionManager()
    
    @Published var lastSentHRV: Int? = nil
    
    private override init() {
        super.init()
        
        if WCSession.isSupported() {
            let session = WCSession.default
            session.delegate = self
            session.activate()
        }
    }
    
    func sendDummyHRV() {
        guard WCSession.isSupported() else {
            print("WCSession not supported")
            return
        }

        let session = WCSession.default
        
        guard session.isPaired else {
            print("No paired Apple Watch")
            return
        }
        
        guard session.isWatchAppInstalled else {
            print("Watch app is not installed")
            return
        }
        
        let hrv = Int.random(in: 0...150)
        lastSentHRV = hrv
        
        if let defaults = UserDefaults(suiteName: "group.hrv.app") {
            defaults.set(hrv, forKey: "latestHRV")
            print("iOS: saved latestHRV =", hrv)
            WidgetCenter.shared.reloadAllTimelines()
        }
        
        let payload: [String: Any] = ["hrv": hrv]
        
        print("Sending dummy HRV:", hrv)
        
        do {
            try session.updateApplicationContext(payload)
            print("updateApplicationContext sent:", payload)
        } catch {
            print("updateApplicationContext error:", error.localizedDescription)
        }
        
        if session.isReachable {
            session.sendMessage(payload, replyHandler: nil) { error in
                print("sendMessage error:", error.localizedDescription)
            }
        } else {
            print("Watch not reachable, only sent applicationContext")
        }
    }
        
    func session(_ session: WCSession,
                 activationDidCompleteWith activationState: WCSessionActivationState,
                 error: Error?) {
        print("WCSession activation state:", activationState.rawValue,
              "error:", String(describing: error))
    }

    func sessionDidBecomeInactive(_ session: WCSession) {}
    
    func sessionDidDeactivate(_ session: WCSession) {
        session.activate()
    }
}

