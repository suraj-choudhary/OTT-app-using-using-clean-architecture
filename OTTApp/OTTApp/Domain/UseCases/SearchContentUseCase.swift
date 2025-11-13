//
//  SearchContentUseCase.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation
import Combine

protocol SearchContentUseCaseProtocol {
    func execute(query: String) -> AnyPublisher<[ContentEntity], Error>
}

final class SearchContentUseCase: SearchContentUseCaseProtocol {
    private let repository: ContentRepositoryProtocol
    
    init(repository: ContentRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(query: String) -> AnyPublisher<[ContentEntity], Error> {
        repository.searchContent(query)
    }
}

