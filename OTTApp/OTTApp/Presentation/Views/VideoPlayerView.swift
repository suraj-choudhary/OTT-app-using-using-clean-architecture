//
//  VideoPlayerView.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import SwiftUI
import AVKit

struct VideoPlayerView: View {
    let content: ContentEntity
    @Environment(\.dismiss) var dismiss
    @State private var player: AVPlayer?
    @State private var showControls = true
    @State private var isPlaying = false
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            if let player = player {
                VideoPlayer(player: player)
                    .onAppear {
                        player.play()
                        isPlaying = true
                    }
                    .onTapGesture {
                        withAnimation {
                            showControls.toggle()
                        }
                    }
            } else {
                LoadingView(message: "Loading...")
            }
            
            // Controls Overlay
            if showControls {
                VideoPlayerControlsView(
                    content: content,
                    isPlaying: isPlaying,
                    onDismiss: {
                        player?.pause()
                        dismiss()
                    },
                    onPlayPause: {
                        if isPlaying {
                            player?.pause()
                        } else {
                            player?.play()
                        }
                        isPlaying.toggle()
                    }
                )
            }
        }
        .onAppear {
            setupPlayer()
        }
        .onDisappear {
            player?.pause()
            player = nil
        }
    }
    
    private func setupPlayer() {
        guard let url = URL(string: content.videoURL) else {
            let sampleURL = URL(string: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4")!
            player = AVPlayer(url: sampleURL)
            return
        }
        player = AVPlayer(url: url)
    }
}

struct LoadingView: View {
    let message: String
    
    var body: some View {
        VStack {
            ProgressView()
                .progressViewStyle(CircularProgressViewStyle(tint: .white))
            Text(message)
                .foregroundColor(.white)
                .padding(.top)
        }
    }
}

struct VideoPlayerControlsView: View {
    let content: ContentEntity
    let isPlaying: Bool
    let onDismiss: () -> Void
    let onPlayPause: () -> Void
    
    var body: some View {
        VStack {
            // Top Bar
            HStack {
                Button(action: onDismiss) {
                    Image(systemName: "xmark")
                        .font(.title2)
                        .foregroundColor(.white)
                        .padding()
                        .background(Color.black.opacity(0.5))
                        .clipShape(Circle())
                }
                
                Spacer()
                
                Text(content.title)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.black.opacity(0.5))
                    .cornerRadius(8)
            }
            .padding()
            
            Spacer()
            
            // Center Play/Pause Button
            Button(action: onPlayPause) {
                Image(systemName: isPlaying ? "pause.circle.fill" : "play.circle.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.white)
                    .background(Color.black.opacity(0.5))
                    .clipShape(Circle())
            }
            
            Spacer()
            
            // Bottom Info
            VStack(alignment: .leading, spacing: 8) {
                Text(content.title)
                    .font(.title2)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                
                Text("\(content.year) • \(content.duration)")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [Color.clear, Color.black.opacity(0.8)]),
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
        }
    }
}

#Preview {
    VideoPlayerView(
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
            cast: ["Actor 1"],
            director: "Director",
            videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
            isFeatured: false
        )
    )
}

