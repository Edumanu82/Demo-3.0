//
//  ContentView.swift
//  Demo
//
//  Created by Eduardo M. Sanchez-Pereyra on 3/17/26.
//

import SwiftUI

// Root view wrapped in NavigationStack for navigation support
struct ContentView: View {
    var body: some View {
        NavigationStack {
            // Main home screen
            HomeView()
        }
    }
}
