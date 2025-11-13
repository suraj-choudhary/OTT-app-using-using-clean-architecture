//
//  GenreTagView.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import SwiftUI

struct GenreTagView: View {
    let genre: Genre
    let style: TagStyle
    
    enum TagStyle {
        case small
        case medium
        case large
        
        var fontSize: Font {
            switch self {
            case .small: return .caption2
            case .medium: return .caption
            case .large: return .subheadline
            }
        }
        
        var horizontalPadding: CGFloat {
            switch self {
            case .small: return 8
            case .medium: return 12
            case .large: return 16
            }
        }
        
        var verticalPadding: CGFloat {
            switch self {
            case .small: return 4
            case .medium: return 6
            case .large: return 8
            }
        }
    }
    
    var body: some View {
        Text(genre.rawValue)
            .font(style.fontSize)
            .foregroundColor(.white)
            .padding(.horizontal, style.horizontalPadding)
            .padding(.vertical, style.verticalPadding)
            .background(Color.red)
            .cornerRadius(16)
    }
}

struct GenreTagsView: View {
    let genres: [Genre]
    let style: GenreTagView.TagStyle
    
    init(genres: [Genre], style: GenreTagView.TagStyle = .medium) {
        self.genres = genres
        self.style = style
    }
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                ForEach(genres, id: \.self) { genre in
                    GenreTagView(genre: genre, style: style)
                }
            }
        }
    }
}

#Preview {
    HStack {
        GenreTagView(genre: .action, style: .small)
        GenreTagView(genre: .comedy, style: .medium)
        GenreTagView(genre: .drama, style: .large)
    }
    .background(Color.black)
    .padding()
}

