//
//  PlayerView.swift
//  Demo
//
//  Created by Eduardo M. Sanchez-Pereyra on 3/17/26.
//

import SwiftUI
import AVKit

// Video playback screen using AVKit
struct PlayerView: View {

    let videoURL: String
    let title: String

    var body: some View {

        // Safely convert string to URL
        if let url = URL(string: videoURL) {

            // Video player from AVKit
            VideoPlayer(player: AVPlayer(url: url))
                .ignoresSafeArea() // Fullscreen playback
                .navigationTitle(title)

        } else {
            // Fallback if URL is invalid
            VStack(spacing: 20) {
                Image(systemName: "exclamationmark.triangle")
                    .font(.system(size: 48))

                Text("Invalid video URL")
                    .font(.title)
            }
        }
    }
}
