//
//  ContentInfoView.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import SwiftUI

struct ContentInfoView: View {
    let year: Int
    let duration: String
    let rating: Double
    
    var body: some View {
        HStack(spacing: 16) {
            InfoItem(icon: "calendar", text: "\(year)")
            InfoItem(icon: "clock", text: duration)
            RatingView(rating: rating)
        }
        .font(.subheadline)
        .foregroundColor(.gray)
    }
}

struct InfoItem: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 4) {
            Image(systemName: icon)
            Text(text)
        }
    }
}

#Preview {
    ContentInfoView(year: 2024, duration: "120 min", rating: 8.5)
        .background(Color.black)
        .padding()
}

