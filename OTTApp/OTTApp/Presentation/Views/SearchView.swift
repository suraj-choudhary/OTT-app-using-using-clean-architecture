//
//  SearchView.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import SwiftUI

struct SearchView: View {
    @StateObject private var viewModel: SearchViewModel
    @Environment(\.dismiss) var dismiss
    @State private var selectedContent: ContentEntity?
    
    init(viewModel: SearchViewModel = DIContainer.shared.makeSearchViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            VStack(spacing: 0) {
                // Search Bar
                SearchBarView(
                    searchText: $viewModel.searchQuery,
                    onDismiss: {
                        dismiss()
                    }
                )
                .padding()
                
                // Search Results
                SearchResultsView(
                    viewModel: viewModel,
                    onContentTap: { content in
                        selectedContent = content
                    }
                )
            }
        }
        .sheet(item: $selectedContent) { content in
            ContentDetailView(content: content)
        }
    }
}

struct SearchBarView: View {
    @Binding var searchText: String
    let onDismiss: () -> Void
    
    var body: some View {
        HStack {
            Button(action: onDismiss) {
                Image(systemName: "chevron.left")
                    .font(.title2)
                    .foregroundColor(.white)
            }
            
            HStack {
                Image(systemName: "magnifyingglass")
                    .foregroundColor(.gray)
                
                TextField("Search movies, shows...", text: $searchText)
                    .foregroundColor(.white)
                    .autocapitalization(.none)
                    .disableAutocorrection(true)
            }
            .padding(12)
            .background(Color.gray.opacity(0.2))
            .cornerRadius(10)
        }
    }
}

struct SearchResultsView: View {
    @ObservedObject var viewModel: SearchViewModel
    let onContentTap: (ContentEntity) -> Void
    
    var body: some View {
        if viewModel.searchQuery.isEmpty {
            EmptyStateView(
                icon: "magnifyingglass",
                message: "Search for movies and shows"
            )
        } else if viewModel.isLoading {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .white))
        } else if viewModel.searchResults.isEmpty {
            EmptyStateView(
                icon: "tray",
                message: "No results found"
            )
        } else {
            ScrollView {
                LazyVStack(spacing: 16) {
                    ForEach(viewModel.searchResults) { content in
                        SearchResultRowView(content: content)
                            .onTapGesture {
                                onContentTap(content)
                            }
                    }
                }
                .padding()
            }
        }
    }
}

struct EmptyStateView: View {
    let icon: String
    let message: String
    
    var body: some View {
        VStack {
            Spacer()
            Image(systemName: icon)
                .font(.system(size: 60))
                .foregroundColor(.gray.opacity(0.5))
            Text(message)
                .font(.headline)
                .foregroundColor(.gray)
            Spacer()
        }
    }
}

struct SearchResultRowView: View {
    let content: ContentEntity
    
    var body: some View {
        HStack(spacing: 16) {
            // Thumbnail
            ContentThumbnailView(
                imageURL: content.thumbnailURL,
                width: 100,
                height: 150
            )
            
            // Content Info
            VStack(alignment: .leading, spacing: 8) {
                Text(content.title)
                    .font(.headline)
                    .foregroundColor(.white)
                
                HStack(spacing: 12) {
                    Text("\(content.year)")
                    Text("•")
                    Text(content.type.rawValue)
                    Text("•")
                    RatingView(rating: content.rating)
                }
                .font(.subheadline)
                .foregroundColor(.gray)
                
                Text(content.description)
                    .font(.caption)
                    .foregroundColor(.gray)
                    .lineLimit(3)
                
                // Genres
                GenreTagsView(genres: Array(content.genres.prefix(3)), style: .small)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(12)
    }
}

struct ContentThumbnailView: View {
    let imageURL: String
    let width: CGFloat
    let height: CGFloat
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(red: 0.2, green: 0.2, blue: 0.3),
                            Color(red: 0.1, green: 0.1, blue: 0.2)
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: width, height: height)
            
            VStack {
                Image(systemName: "photo")
                    .font(.system(size: 30))
                    .foregroundColor(.white.opacity(0.3))
            }
        }
    }
}

#Preview {
    SearchView()
}

