//
//  SampleData.swift
//  Demo
//
//  Created by Eduardo M. Sanchez-Pereyra on 3/17/26.
//

import Foundation

// Static sample data used to populate the UI
struct SampleData {

    // List of movies/shows
    static let movies: [Movie] = [
        Movie(
            title: "Big Buck Bunny",
            description: "A short animated film used as a demo video.",
            posterURL: "https://via.placeholder.com/300x450.png?text=Big+Buck+Bunny",
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
            category: "Featured"
        ),
        Movie(
            title: "Elephant Dream",
            description: "A classic open movie used for demo playback.",
            posterURL: "https://via.placeholder.com/300x450.png?text=Elephant+Dream",
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
            category: "Featured"
        ),
        Movie(
            title: "For Bigger Blazes",
            description: "Sample content for testing video playback.",
            posterURL: "https://via.placeholder.com/300x450.png?text=For+Bigger+Blazes",
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
            category: "Movies"
        ),
        Movie(
            title: "For Bigger Escape",
            description: "Another demo clip for your tvOS app.",
            posterURL: "https://via.placeholder.com/300x450.png?text=For+Bigger+Escape",
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerEscape.mp4",
            category: "Movies"
        ),
        Movie(
            title: "Sintel",
            description: "Fantasy animated short film often used in demos.",
            posterURL: "https://via.placeholder.com/300x450.png?text=Sintel",
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/Sintel.mp4",
            category: "Shows"
        ),
        Movie(
            title: "Tears of Steel",
            description: "Sci-fi short film with action and visual effects.",
            posterURL: "https://via.placeholder.com/300x450.png?text=Tears+of+Steel",
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/TearsOfSteel.mp4",
            category: "Shows"
        )
    ]

    // Categories used to group movies
    static let categories: [String] = ["Featured", "Movies", "Shows"]
}
