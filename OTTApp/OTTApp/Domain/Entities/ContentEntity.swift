//
//  ContentEntity.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation

enum ContentType: String, CaseIterable {
    case movie = "Movie"
    case tvShow = "TV Show"
}

enum Genre: String, CaseIterable {
    case action = "Action"
    case comedy = "Comedy"
    case drama = "Drama"
    case thriller = "Thriller"
    case horror = "Horror"
    case sciFi = "Sci-Fi"
    case romance = "Romance"
    case documentary = "Documentary"
}

struct ContentEntity: Identifiable, Hashable {
    let id: UUID
    let title: String
    let description: String
    let thumbnailURL: String
    let posterURL: String
    let year: Int
    let rating: Double
    let duration: String
    let type: ContentType
    let genres: [Genre]
    let cast: [String]
    let director: String
    let videoURL: String
    let isFeatured: Bool
    
    init(
        id: UUID = UUID(),
        title: String,
        description: String,
        thumbnailURL: String,
        posterURL: String,
        year: Int,
        rating: Double,
        duration: String,
        type: ContentType,
        genres: [Genre],
        cast: [String],
        director: String,
        videoURL: String,
        isFeatured: Bool
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.thumbnailURL = thumbnailURL
        self.posterURL = posterURL
        self.year = year
        self.rating = rating
        self.duration = duration
        self.type = type
        self.genres = genres
        self.cast = cast
        self.director = director
        self.videoURL = videoURL
        self.isFeatured = isFeatured
    }
}

