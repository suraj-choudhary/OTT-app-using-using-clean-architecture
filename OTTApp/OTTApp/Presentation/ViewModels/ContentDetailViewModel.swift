//
//  ContentDetailViewModel.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation
import Combine

final class ContentDetailViewModel: ObservableObject {
    @Published var content: ContentEntity?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let getContentByIdUseCase: GetContentByIdUseCaseProtocol
    private var cancellables = Set<AnyCancellable>()
    
    init(
        content: ContentEntity? = nil,
        getContentByIdUseCase: GetContentByIdUseCaseProtocol
    ) {
        self.content = content
        self.getContentByIdUseCase = getContentByIdUseCase
    }
    
    func loadContent(id: UUID) {
        guard content == nil else { return }
        
        isLoading = true
        errorMessage = nil
        
        getContentByIdUseCase.execute(id: id)
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { [weak self] completion in
                    self?.isLoading = false
                    if case .failure(let error) = completion {
                        self?.errorMessage = error.localizedDescription
                    }
                },
                receiveValue: { [weak self] loadedContent in
                    self?.content = loadedContent
                }
            )
            .store(in: &cancellables)
    }
}

