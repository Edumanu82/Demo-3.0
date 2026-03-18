//
//  PosterCard.swift
//  Demo
//
//  Created by Eduardo M. Sanchez-Pereyra on 3/17/26.
//

import SwiftUI

// Individual poster card shown in horizontal rows
struct PosterCard: View {

    let movie: Movie

    // Track focus state (important for tvOS)
    @FocusState private var isFocused: Bool

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            // Load image from URL
            AsyncImage(url: URL(string: movie.posterURL)) { phase in
                switch phase {

                case .empty:
                    // Show loading state
                    ZStack {
                        RoundedRectangle(cornerRadius: 18)
                            .fill(.gray.opacity(0.25))
                        ProgressView()
                    }

                case .success(let image):
                    // Successfully loaded image
                    image
                        .resizable()
                        .scaledToFill()

                case .failure:
                    // Fallback if image fails
                    ZStack {
                        RoundedRectangle(cornerRadius: 18)
                            .fill(.gray.opacity(0.25))
                        Image(systemName: "film")
                            .font(.system(size: 40))
                    }

                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 260, height: 390)
            .clipShape(RoundedRectangle(cornerRadius: 18))

            // Scale and shadow when focused (tvOS effect)
            .scaleEffect(isFocused ? 1.08 : 1.0)
            .shadow(radius: isFocused ? 16 : 4)

            // Movie title
            Text(movie.title)
                .font(.headline)
                .lineLimit(1)
                .frame(width: 260, alignment: .leading)
        }

        // Make view focusable (tvOS remote navigation)
        .focusable()
        .focused($isFocused)

        // Animate focus changes
        .animation(.easeInOut(duration: 0.2), value: isFocused)
    }
}
