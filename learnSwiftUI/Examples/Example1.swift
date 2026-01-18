//
//  Example1.swift
//  learnSwiftUI
//
//  Created by Vasu Nageshri on 18/01/26.
//

// @State and @Binding

import SwiftUI

struct Movie: Identifiable {
    var id = UUID()
    var name: String
    var isFavorite: Bool = false
}

struct Example1: View {
    @State private var movies = [
        Movie(name: "Inception"),
        Movie(name: "The Dark Knight"),
        Movie(name: "Interstellar"),
        Movie(name: "The Prestige")
    ]
    
    var body: some View {
        NavigationSplitView {
            List($movies) { $movie in
                MovieRow(movie: $movie)
            }
            
            Spacer()
            
            Text("Favorite Movies : \(movies.filter(\.isFavorite).count)")
                .font(.headline)
                .padding(.vertical , 20)
        } detail: {
            Text("Select a movie")
        }
        .navigationTitle("Movies")

           
    }
}

struct MovieRow: View {
    @Binding var movie: Movie
    
    var body: some View {
        HStack {
            Text(movie.name)
                .bold()
            Spacer()
            Button(action: {
                movie.isFavorite.toggle()
            }) {
                Image(systemName: movie.isFavorite ? "heart.fill" : "heart")
                    .foregroundColor(movie.isFavorite ? .red : .gray)
            }
            .buttonStyle(.borderless)
        }
    }
}

#Preview {
    Example1()
}
