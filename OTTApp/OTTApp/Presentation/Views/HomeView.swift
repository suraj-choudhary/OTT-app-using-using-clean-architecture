//
//  HomeView.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel: HomeViewModel
    @State private var selectedContent: ContentEntity?
    @State private var showSearch = false
    
    init(viewModel: HomeViewModel = DIContainer.shared.makeHomeViewModel()) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
            if viewModel.isLoading && viewModel.featuredContent.isEmpty {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
            } else {
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {
                        // Featured Content Section
                        if let featured = viewModel.featuredContent.first {
                            FeaturedContentView(
                                content: featured,
                                onPlay: {
                                    selectedContent = featured
                                },
                                onMoreInfo: {
                                    selectedContent = featured
                                }
                            )
                        }
                        
                        // Category Rows
                        ForEach(Genre.allCases, id: \.self) { genre in
                            CategoryRowView(
                                title: genre.rawValue,
                                content: viewModel.getContentForGenre(genre)
                            ) { content in
                                selectedContent = content
                            }
                            .padding(.top, 20)
                        }
                    }
                }
            }
            
            // Top Bar
            TopBarView(onSearchTap: {
                showSearch = true
            })
        }
        .sheet(item: $selectedContent) { content in
            ContentDetailView(content: content)
        }
        .sheet(isPresented: $showSearch) {
            SearchView()
        }
        .onAppear {
            viewModel.loadContent()
        }
    }
}

struct TopBarView: View {
    let onSearchTap: () -> Void
    
    var body: some View {
        VStack {
            HStack {
                Text("OTTApp")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(.red)
                
                Spacer()
                
                Button(action: onSearchTap) {
                    Image(systemName: "magnifyingglass")
                        .font(.title2)
                        .foregroundColor(.white)
                }
            }
            .padding(.horizontal, 20)
            .padding(.top, 10)
            .background(
                LinearGradient(
                    gradient: Gradient(colors: [Color.black.opacity(0.8), Color.clear]),
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            
            Spacer()
        }
    }
}

#Preview {
    HomeView()
}

