//
//  ContentRepositoryProtocol.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation
import Combine

protocol ContentRepositoryProtocol {
    func getFeaturedContent() -> AnyPublisher<[ContentEntity], Error>
    func getAllContent() -> AnyPublisher<[ContentEntity], Error>
    func getContentByGenre(_ genre: Genre) -> AnyPublisher<[ContentEntity], Error>
    func searchContent(_ query: String) -> AnyPublisher<[ContentEntity], Error>
    func getContentById(_ id: UUID) -> AnyPublisher<ContentEntity?, Error>
}

