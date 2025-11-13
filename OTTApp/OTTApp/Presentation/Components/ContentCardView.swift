//
//  ContentCardView.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import SwiftUI

struct ContentCardView: View {
    let content: ContentEntity
    let cardWidth: CGFloat
    let cardHeight: CGFloat
    
    init(
        content: ContentEntity,
        cardWidth: CGFloat = 150,
        cardHeight: CGFloat = 225
    ) {
        self.content = content
        self.cardWidth = cardWidth
        self.cardHeight = cardHeight
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Thumbnail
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
                    .frame(width: cardWidth, height: cardHeight)
                
                VStack {
                    Image(systemName: "photo")
                        .font(.system(size: 40))
                        .foregroundColor(.white.opacity(0.3))
                    Text(content.title)
                        .font(.caption)
                        .foregroundColor(.white.opacity(0.5))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 8)
                }
            }
            
            // Rating
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .foregroundColor(.yellow)
                    .font(.caption)
                Text(String(format: "%.1f", content.rating))
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.8))
            }
        }
        .frame(width: cardWidth)
    }
}

#Preview {
    ContentCardView(
        content: ContentEntity(
            title: "Sample Movie",
            description: "Description",
            thumbnailURL: "",
            posterURL: "",
            year: 2024,
            rating: 8.5,
            duration: "120 min",
            type: .movie,
            genres: [.action],
            cast: ["Actor"],
            director: "Director",
            videoURL: "",
            isFeatured: false
        )
    )
    .background(Color.black)
}

