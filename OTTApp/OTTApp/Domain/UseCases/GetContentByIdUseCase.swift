//
//  GetContentByIdUseCase.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation
import Combine

protocol GetContentByIdUseCaseProtocol {
    func execute(id: UUID) -> AnyPublisher<ContentEntity?, Error>
}

final class GetContentByIdUseCase: GetContentByIdUseCaseProtocol {
    private let repository: ContentRepositoryProtocol
    
    init(repository: ContentRepositoryProtocol) {
        self.repository = repository
    }
    
    func execute(id: UUID) -> AnyPublisher<ContentEntity?, Error> {
        repository.getContentById(id)
    }
}

