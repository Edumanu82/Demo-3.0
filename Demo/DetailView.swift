//
//  DetailView.swift
//  Demo
//
//  Created by Eduardo M. Sanchez-Pereyra on 3/17/26.
//

import SwiftUI

// Screen showing movie details
struct DetailView: View {

    let movie: Movie

    var body: some View {
        VStack(spacing: 30) {

            // Poster image
            AsyncImage(url: URL(string: movie.posterURL)) { phase in
                switch phase {

                case .empty:
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.gray.opacity(0.25))
                        .overlay {
                            ProgressView()
                        }

                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()

                case .failure:
                    RoundedRectangle(cornerRadius: 20)
                        .fill(.gray.opacity(0.25))
                        .overlay {
                            Image(systemName: "film")
                                .font(.system(size: 50))
                        }

                @unknown default:
                    EmptyView()
                }
            }
            .frame(width: 400, height: 600)
            .clipShape(RoundedRectangle(cornerRadius: 20))

            // Title
            Text(movie.title)
                .font(.largeTitle)
                .bold()

            // Description
            Text(movie.description)
                .font(.title3)
                .multilineTextAlignment(.center)
                .frame(maxWidth: 900)

            // Button to navigate to video player
            NavigationLink {
                PlayerView(videoURL: movie.videoURL, title: movie.title)
            } label: {
                Label("Play", systemImage: "play.fill")
                    .font(.title2)
                    .padding(.horizontal, 30)
                    .padding(.vertical, 16)
                    .background(.blue)
                    .foregroundStyle(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 14))
            }
            .buttonStyle(.plain)

            Spacer()
        }
        .padding(40)
        .navigationTitle(movie.title)
    }
}
