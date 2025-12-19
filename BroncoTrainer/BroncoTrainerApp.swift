//
//  BroncoTrainerApp.swift
//  BroncoTrainer
//
//  Created by Jackson Evarts on 1/19/25.
//

import SwiftUI

@main
struct BroncoTrainerApp: App {
    @StateObject private var audioTimerManager = GlobalAudioTimerManager()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(audioTimerManager)
        }
    }
}
