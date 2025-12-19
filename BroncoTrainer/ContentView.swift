//
//  ContentView.swift
//  BroncoTrainer
//
//  Created by Jackson Evarts on 1/19/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var audioTimerManager: GlobalAudioTimerManager

    var body: some View {
        NavigationStack {
            ZStack {
                Color.lightGrey
                    .edgesIgnoringSafeArea(.all)

                VStack {
                    Spacer()

                    TitlePage(title: "Bronco Trainer", fontSize: 35)
                        .padding()

                    Image("Bronco")
                        .resizable()
                        .aspectRatio(contentMode: .fit)
                        .frame(maxWidth: 300, maxHeight: 300)
                        .frame(maxWidth: .infinity)

                    Spacer()

                    CustomNavButton(
                        text: "Start Workout",
                        destination: BroncoWorkoutsView()
                    )
                    .padding(.vertical)

                    Spacer()
                }
            }
        }
        .tint(.primaryGold)
    }
}

#Preview {
    ContentView()
        .environmentObject(GlobalAudioTimerManager())
}
