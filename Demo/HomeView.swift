//
//  HomeView.swift
//  Demo
//
//  Created by Eduardo M. Sanchez-Pereyra on 3/17/26.
//

import SwiftUI

// Main screen showing categories and horizontal rows
struct HomeView: View {

    // Load sample data
    let movies = SampleData.movies
    let categories = SampleData.categories

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 40) {

                // App title
                Text("My TV App")
                    .font(.largeTitle)
                    .bold()
                    .padding(.horizontal)

                // Loop through each category
                ForEach(categories, id: \.self) { category in

                    VStack(alignment: .leading, spacing: 16) {

                        // Category title
                        Text(category)
                            .font(.title2)
                            .bold()
                            .padding(.horizontal)

                        // Horizontal scroll of posters
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 30) {

                                // Filter movies by category
                                ForEach(movies.filter { $0.category == category }) { movie in

                                    // Navigate to detail screen when selected
                                    NavigationLink(value: movie) {
                                        PosterCard(movie: movie)
                                    }
                                    .buttonStyle(.plain)
                                }
                            }
                            .padding(.horizontal)
                        }
                    }
                }
            }
            .padding(.vertical)
        }

        // Define navigation destination for Movie
        .navigationDestination(for: Movie.self) { movie in
            DetailView(movie: movie)
        }
    }
}
