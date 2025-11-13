//
//  CategoryRowView.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import SwiftUI

struct CategoryRowView: View {
    let title: String
    let content: [ContentEntity]
    let onContentTap: (ContentEntity) -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .padding(.horizontal, 20)
            
            if content.isEmpty {
                EmptyCategoryView()
                    .padding(.horizontal, 20)
            } else {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(content) { item in
                            ContentCardView(content: item)
                                .onTapGesture {
                                    onContentTap(item)
                                }
                        }
                    }
                    .padding(.horizontal, 20)
                }
            }
        }
    }
}

struct EmptyCategoryView: View {
    var body: some View {
        HStack {
            Spacer()
            Text("No content available")
                .font(.subheadline)
                .foregroundColor(.gray)
            Spacer()
        }
        .padding(.vertical, 20)
    }
}

#Preview {
    CategoryRowView(
        title: "Action",
        content: [],
        onContentTap: { _ in }
    )
    .background(Color.black)
}

