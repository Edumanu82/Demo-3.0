//
//  Movie.swift
//  Demo
//
//  Created by Eduardo M. Sanchez-Pereyra on 3/17/26.
//

import Foundation

// Model representing a movie or show
struct Movie: Identifiable, Hashable {
    // Unique ID for SwiftUI lists/navigation
    let id = UUID()

    // Movie properties
    let title: String
    let description: String
    let posterURL: String   // URL for poster image
    let videoURL: String    // URL for video playback
    let category: String    // Category (Featured, Movies, Shows)
}
