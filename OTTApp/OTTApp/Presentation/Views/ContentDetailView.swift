//
//  ContentDetailView.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import SwiftUI

struct ContentDetailView: View {
    let content: ContentEntity
    @Environment(\.dismiss) var dismiss
    @StateObject private var viewModel: ContentDetailViewModel
    @State private var showPlayer = false
    
    init(content: ContentEntity) {
        self.content = content
        _viewModel = StateObject(wrappedValue: DIContainer.shared.makeContentDetailViewModel(content: content))
    }
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 20) {
                    // Poster Image
                    PosterImageView(imageURL: content.posterURL, title: content.title)
                    
                    VStack(alignment: .leading, spacing: 16) {
                        // Title and Info
                        VStack(alignment: .leading, spacing: 8) {
                            Text(content.title)
                                .font(.system(size: 32, weight: .bold))
                                .foregroundColor(.white)
                            
                            ContentInfoView(
                                year: content.year,
                                duration: content.duration,
                                rating: content.rating
                            )
                        }
                        
                        // Action Buttons
                        ActionButtonsView(
                            onPlay: {
                                showPlayer = true
                            },
                            onAddToList: {},
                            onLike: {}
                        )
                        
                        // Description
                        Text(content.description)
                            .font(.body)
                            .foregroundColor(.white)
                            .lineSpacing(4)
                        
                        // Genres
                        SectionView(title: "Genres") {
                            GenreTagsView(genres: content.genres)
                        }
                        
                        // Cast
                        SectionView(title: "Cast") {
                            CastListView(cast: content.cast)
                        }
                        
                        // Director
                        SectionView(title: "Director") {
                            Text(content.director)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                    .padding(20)
                }
            }
            
            // Close Button
            CloseButtonView(onDismiss: {
                dismiss()
            })
        }
        .fullScreenCover(isPresented: $showPlayer) {
            VideoPlayerView(content: content)
        }
    }
}

struct PosterImageView: View {
    let imageURL: String
    let title: String
    
    var body: some View {
        ZStack {
            Rectangle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(red: 0.2, green: 0.1, blue: 0.3),
                            Color.black
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 400)
                .overlay(
                    VStack {
                        Image(systemName: "photo")
                            .font(.system(size: 60))
                            .foregroundColor(.white.opacity(0.3))
                        Text(title)
                            .font(.title)
                            .foregroundColor(.white.opacity(0.5))
                    }
                )
        }
    }
}

struct ActionButtonsView: View {
    let onPlay: () -> Void
    let onAddToList: () -> Void
    let onLike: () -> Void
    
    var body: some View {
        HStack(spacing: 16) {
            PrimaryButton(title: "Play", icon: "play.fill", action: onPlay)
                .frame(maxWidth: .infinity)
            
            IconButton(icon: "plus", action: onAddToList)
            IconButton(icon: "hand.thumbsup", action: onLike)
        }
    }
}

struct IconButton: View {
    let icon: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.headline)
                .foregroundColor(.white)
                .frame(width: 50, height: 50)
                .background(Color.gray.opacity(0.3))
                .cornerRadius(8)
        }
    }
}

struct SectionView<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
                .foregroundColor(.white)
            
            content
        }
    }
}

struct CastListView: View {
    let cast: [String]
    
    var body: some View {
        ForEach(cast, id: \.self) { actor in
            Text("• \(actor)")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
    }
}

struct CloseButtonView: View {
    let onDismiss: () -> Void
    
    var body: some View {
        VStack {
            HStack {
                Spacer()
                Button(action: onDismiss) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title)
                        .foregroundColor(.white)
                        .background(Color.black.opacity(0.5))
                        .clipShape(Circle())
                }
                .padding(20)
            }
            Spacer()
        }
    }
}

#Preview {
    ContentDetailView(
        content: ContentEntity(
            title: "Sample Movie",
            description: "A sample description",
            thumbnailURL: "",
            posterURL: "",
            year: 2024,
            rating: 8.5,
            duration: "120 min",
            type: .movie,
            genres: [.action, .drama],
            cast: ["Actor 1", "Actor 2"],
            director: "Director Name",
            videoURL: "",
            isFeatured: false
        )
    )
}

