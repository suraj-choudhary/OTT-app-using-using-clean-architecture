//
//  GetContentByGenreUseCase.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation
import Combine

protocol GetContentByGenreUseCaseProtocol {
    func execute(genre: Genre) -> AnyPublisher<[ContentEntity], Error>
}

final class GetContentByGenreUseCase: GetContentByGenreUseCaseProtocol {
    private let repository: ContentRepositoryProtocol
    
    init(repository: ContentRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(genre: Genre) -> AnyPublisher<[ContentEntity], Error> {
        repository.getContentByGenre(genre)
    }
}

