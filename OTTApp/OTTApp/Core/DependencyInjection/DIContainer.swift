//
//  DIContainer.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation

final class DIContainer {
    static let shared = DIContainer()
    
    // MARK: - Data Sources
    lazy var contentDataSource: ContentDataSourceProtocol = {
        MockContentDataSource()
    }()
    
    // MARK: - Repositories
    lazy var contentRepository: ContentRepositoryProtocol = {
        ContentRepository(dataSource: contentDataSource)
    }()
    
    // MARK: - Use Cases
    lazy var getFeaturedContentUseCase: GetFeaturedContentUseCaseProtocol = {
        GetFeaturedContentUseCase(repository: contentRepository)
    }()
    
    lazy var getContentByGenreUseCase: GetContentByGenreUseCaseProtocol = {
        GetContentByGenreUseCase(repository: contentRepository)
    }()
    
    lazy var searchContentUseCase: SearchContentUseCaseProtocol = {
        SearchContentUseCase(repository: contentRepository)
    }()
    
    lazy var getContentByIdUseCase: GetContentByIdUseCaseProtocol = {
        GetContentByIdUseCase(repository: contentRepository)
    }()
    
    // MARK: - ViewModels
    func makeHomeViewModel() -> HomeViewModel {
        HomeViewModel(
            getFeaturedContentUseCase: getFeaturedContentUseCase,
            getContentByGenreUseCase: getContentByGenreUseCase
        )
    }
    
    func makeSearchViewModel() -> SearchViewModel {
        SearchViewModel(searchContentUseCase: searchContentUseCase)
    }
    
    func makeContentDetailViewModel(content: ContentEntity? = nil) -> ContentDetailViewModel {
        ContentDetailViewModel(
            content: content,
            getContentByIdUseCase: getContentByIdUseCase
        )
    }
    
    private init() {}
}

