//
//  GetFeaturedContentUseCase.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation
import Combine

protocol GetFeaturedContentUseCaseProtocol {
    func execute() -> AnyPublisher<[ContentEntity], Error>
}

final class GetFeaturedContentUseCase: GetFeaturedContentUseCaseProtocol {
    private let repository: ContentRepositoryProtocol
    
    init(repository: ContentRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute() -> AnyPublisher<[ContentEntity], Error> {
        repository.getFeaturedContent()
    }
}

