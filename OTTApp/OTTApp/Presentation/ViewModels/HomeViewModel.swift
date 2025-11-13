//
//  HomeViewModel.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation
import Combine

final class HomeViewModel: ObservableObject {
    @Published var featuredContent: [ContentEntity] = []
    @Published var contentByGenre: [Genre: [ContentEntity]] = [:]
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let getFeaturedContentUseCase: GetFeaturedContentUseCaseProtocol
    private let getContentByGenreUseCase: GetContentByGenreUseCaseProtocol
    private var cancellables = Set<AnyCancellable>()
    
    init(
        getFeaturedContentUseCase: GetFeaturedContentUseCaseProtocol,
        getContentByGenreUseCase: GetContentByGenreUseCaseProtocol
    ) {
        self.getFeaturedContentUseCase = getFeaturedContentUseCase
        self.getContentByGenreUseCase = getContentByGenreUseCase
    }
    
    func loadContent() {
        isLoading = true
        errorMessage = nil
        
        // Load featured content
        getFeaturedContentUseCase.execute()
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] content in
                    self?.featuredContent = content
                }
            )
            .store(in: &cancellables)
        
        // Load content by genre
        for genre in Genre.allCases {
            getContentByGenreUseCase.execute(genre: genre)
                .receive(on: DispatchQueue.main)
                .sink(
                    receiveCompletion: { _ in },
                    receiveValue: { [weak self] content in
                        self?.contentByGenre[genre] = content
                    }
                )
                .store(in: &cancellables)
        }
    }
    
    func getContentForGenre(_ genre: Genre) -> [ContentEntity] {
        contentByGenre[genre] ?? []
    }
}

