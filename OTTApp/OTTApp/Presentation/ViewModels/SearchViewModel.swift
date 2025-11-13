//
//  SearchViewModel.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation
import Combine

final class SearchViewModel: ObservableObject {
    @Published var searchResults: [ContentEntity] = []
    @Published var searchQuery: String = "" {
        didSet {
            searchContent()
        }
    }
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let searchContentUseCase: SearchContentUseCaseProtocol
    private var cancellables = Set<AnyCancellable>()
    
    init(searchContentUseCase: SearchContentUseCaseProtocol) {
        self.searchContentUseCase = searchContentUseCase
    }
    
    private func searchContent() {
        guard !searchQuery.isEmpty else {
            searchResults = []
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        searchContentUseCase.execute(query: searchQuery)
            .debounce(for: .milliseconds(300), scheduler: DispatchQueue.main)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] results in
                    self?.searchResults = results
                }
            )
            .store(in: &cancellables)
    }
}

