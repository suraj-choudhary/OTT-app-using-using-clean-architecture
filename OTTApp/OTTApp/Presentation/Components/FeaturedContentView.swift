//
//  FeaturedContentView.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import SwiftUI

struct FeaturedContentView: View {
    let content: ContentEntity
    let onPlay: () -> Void
    let onMoreInfo: () -> Void
    
    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Placeholder for featured image
            Rectangle()
                .fill(
                    LinearGradient(
                        gradient: Gradient(colors: [
                            Color(red: 0.1, green: 0.1, blue: 0.2),
                            Color.black
                        ]),
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(height: 500)
                .overlay(
                    // Simulated image with gradient overlay
                    ZStack {
                        Rectangle()
                            .fill(Color(red: 0.2, green: 0.1, blue: 0.3))
                        
                        VStack {
                            Image(systemName: "play.circle.fill")
                                .font(.system(size: 80))
                                .foregroundColor(.white.opacity(0.3))
                            Text(content.title)
                                .font(.system(size: 24, weight: .bold))
                                .foregroundColor(.white.opacity(0.5))
                        }
                    }
                )
            
            // Content Info Overlay
            VStack(alignment: .leading, spacing: 12) {
                Text(content.title)
                    .font(.system(size: 48, weight: .bold))
                    .foregroundColor(.white)
                    .shadow(color: .black.opacity(0.5), radius: 5, x: 0, y: 2)
                
                HStack(spacing: 20) {
                    PrimaryButton(title: "Play", icon: "play.fill", action: onPlay)
                    SecondaryButton(title: "More Info", icon: "info.circle", action: onMoreInfo)
                }
                
                Text(content.description)
                    .font(.subheadline)
                    .foregroundColor(.white)
                    .lineLimit(3)
                    .shadow(color: .black.opacity(0.5), radius: 5, x: 0, y: 2)
            }
            .padding(30)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [Color.clear, Color.black.opacity(0.8)]),
                    startPoint: .center,
                    endPoint: .bottom
                )
            )
        }
    }
}

struct PrimaryButton: View {
    let title: String
    let icon: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                Text(title)
            }
            .font(.headline)
            .foregroundColor(.black)
            .padding(.horizontal, 30)
            .padding(.vertical, 12)
            .background(Color.white)
            .cornerRadius(6)
        }
    }
}

struct SecondaryButton: View {
    let title: String
    let icon: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                Image(systemName: icon)
                Text(title)
            }
            .font(.headline)
            .foregroundColor(.white)
            .padding(.horizontal, 30)
            .padding(.vertical, 12)
            .background(Color.gray.opacity(0.3))
            .cornerRadius(6)
        }
    }
}

#Preview {
    FeaturedContentView(
        content: ContentEntity(
            title: "Sample Movie",
            description: "A sample description",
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
            isFeatured: true
        ),
        onPlay: {},
        onMoreInfo: {}
    )
}

