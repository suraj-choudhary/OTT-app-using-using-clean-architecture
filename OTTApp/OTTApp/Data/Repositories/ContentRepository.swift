//
//  ContentRepository.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation
import Combine

final class ContentRepository: ContentRepositoryProtocol {
    private let dataSource: ContentDataSourceProtocol
    private var allContentCache: [ContentEntity] = []
    
    init(dataSource: ContentDataSourceProtocol) {
        self.dataSource = dataSource
        loadContent()
    }
    
    func getFeaturedContent() -> AnyPublisher<[ContentEntity], Error> {
        loadContentIfNeeded()
            .map { content in
                content.filter { $0.isFeatured }
            }
            .eraseToAnyPublisher()
    }
    
    func getAllContent() -> AnyPublisher<[ContentEntity], Error> {
        loadContentIfNeeded()
    }
    
    func getContentByGenre(_ genre: Genre) -> AnyPublisher<[ContentEntity], Error> {
        loadContentIfNeeded()
            .map { content in
                content.filter { $0.genres.contains(genre) }
            }
            .eraseToAnyPublisher()
    }
    
    func searchContent(_ query: String) -> AnyPublisher<[ContentEntity], Error> {
        loadContentIfNeeded()
            .map { content in
                guard !query.isEmpty else { return [] }
                return content.filter { entity in
                    entity.title.localizedCaseInsensitiveContains(query) ||
                    entity.description.localizedCaseInsensitiveContains(query) ||
                    entity.cast.joined(separator: " ").localizedCaseInsensitiveContains(query)
                }
            }
            .eraseToAnyPublisher()
    }
    
    func getContentById(_ id: UUID) -> AnyPublisher<ContentEntity?, Error> {
        loadContentIfNeeded()
            .map { content in
                content.first { $0.id == id }
            }
            .eraseToAnyPublisher()
    }
    
    private func loadContent() {
        _ = dataSource.fetchAllContent()
            .sink(
                receiveCompletion: { _ in },
                receiveValue: { [weak self] content in
                    self?.allContentCache = content
                }
            )
    }
    
    private func loadContentIfNeeded() -> AnyPublisher<[ContentEntity], Error> {
        if allContentCache.isEmpty {
            return dataSource.fetchAllContent()
                .handleEvents(receiveOutput: { [weak self] content in
                    self?.allContentCache = content
                })
                .eraseToAnyPublisher()
        } else {
            return Just(allContentCache)
                .setFailureType(to: Error.self)
                .eraseToAnyPublisher()
        }
    }
}

