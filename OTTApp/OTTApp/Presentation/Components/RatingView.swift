//
//  RatingView.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import SwiftUI

struct RatingView: View {
    let rating: Double
    let showLabel: Bool
    
    init(rating: Double, showLabel: Bool = true) {
        self.rating = rating
        self.showLabel = showLabel
    }
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: "star.fill")
                .foregroundColor(.yellow)
                .font(.caption)
            if showLabel {
                Text(String(format: "%.1f", rating))
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.8))
            }
        }
    }
}

#Preview {
    RatingView(rating: 8.5)
        .background(Color.black)
        .padding()
}

