//
//  MockContentDataSource.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation
import Combine

final class MockContentDataSource: ContentDataSourceProtocol {
    func fetchAllContent() -> AnyPublisher<[ContentEntity], Error> {
        let content = generateSampleData()
        return Just(content)
            .setFailureType(to: Error.self)
            .eraseToAnyPublisher()
    }
    
    private func generateSampleData() -> [ContentEntity] {
        [
            // Featured Content
            ContentEntity(
                title: "Stranger Things",
                description: "When a young boy vanishes, a small town uncovers a mystery involving secret experiments, terrifying supernatural forces and one strange little girl.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/49WJfeN0moxb9IPfGn8AIqMGskD.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/49WJfeN0moxb9IPfGn8AIqMGskD.jpg",
                year: 2016,
                rating: 8.7,
                duration: "50 min",
                type: .tvShow,
                genres: [.drama, .sciFi, .thriller],
                cast: ["Millie Bobby Brown", "Finn Wolfhard", "David Harbour"],
                director: "The Duffer Brothers",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                isFeatured: true
            ),
            ContentEntity(
                title: "The Dark Knight",
                description: "Batman raises the stakes in his war on crime with the help of Lt. Jim Gordon and District Attorney Harvey Dent.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/qJ2tW6WMUDux911r6m7haRef0WH.jpg",
                year: 2008,
                rating: 9.0,
                duration: "152 min",
                type: .movie,
                genres: [.action, .thriller, .drama],
                cast: ["Christian Bale", "Heath Ledger", "Aaron Eckhart"],
                director: "Christopher Nolan",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
                isFeatured: true
            ),
            ContentEntity(
                title: "The Crown",
                description: "Follows the political rivalries and romance of Queen Elizabeth II's reign and the events that shaped the second half of the 20th century.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/1M876KPjulVwppEpldhdc8V4o68.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/1M876KPjulVwppEpldhdc8V4o68.jpg",
                year: 2016,
                rating: 8.6,
                duration: "60 min",
                type: .tvShow,
                genres: [.drama],
                cast: ["Claire Foy", "Matt Smith", "Olivia Colman"],
                director: "Peter Morgan",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
                isFeatured: true
            ),
            
            // Action
            ContentEntity(
                title: "John Wick",
                description: "An ex-hit-man comes out of retirement to track down the gangsters that took everything from him.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/fZPSd91yGE9fCcCe6OoQr6E3Bev.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/fZPSd91yGE9fCcCe6OoQr6E3Bev.jpg",
                year: 2014,
                rating: 7.4,
                duration: "101 min",
                type: .movie,
                genres: [.action, .thriller],
                cast: ["Keanu Reeves", "Michael Nyqvist", "Alfie Allen"],
                director: "Chad Stahelski",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                isFeatured: false
            ),
            ContentEntity(
                title: "Mad Max: Fury Road",
                description: "In a post-apocalyptic wasteland, Max teams up with a mysterious woman to escape from a tyrannical warlord.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/hA2ple9q4mMDvHGW2UbQFx8gxH2.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/hA2ple9q4mMDvHGW2UbQFx8gxH2.jpg",
                year: 2015,
                rating: 8.1,
                duration: "120 min",
                type: .movie,
                genres: [.action, .sciFi],
                cast: ["Tom Hardy", "Charlize Theron", "Nicholas Hoult"],
                director: "George Miller",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
                isFeatured: false
            ),
            
            // Comedy
            ContentEntity(
                title: "The Office",
                description: "A mockumentary on a group of typical office workers, where the workday consists of ego clashes, inappropriate behavior, and tedium.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/9qpb61wZ8uTgN0nRkXe0Ff7qJ5b.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/9qpb61wZ8uTgN0nRkXe0Ff7qJ5b.jpg",
                year: 2005,
                rating: 8.9,
                duration: "22 min",
                type: .tvShow,
                genres: [.comedy],
                cast: ["Steve Carell", "John Krasinski", "Jenna Fischer"],
                director: "Greg Daniels",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
                isFeatured: false
            ),
            ContentEntity(
                title: "The Grand Budapest Hotel",
                description: "The adventures of Gustave H, a legendary concierge at a famous hotel, and Zero Moustafa, the lobby boy who becomes his most trusted friend.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/nX5XotM9yprCKarRH4fzOq1VM1J.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/nX5XotM9yprCKarRH4fzOq1VM1J.jpg",
                year: 2014,
                rating: 8.1,
                duration: "99 min",
                type: .movie,
                genres: [.comedy, .drama],
                cast: ["Ralph Fiennes", "F. Murray Abraham", "Mathieu Amalric"],
                director: "Wes Anderson",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                isFeatured: false
            ),
            
            // Drama
            ContentEntity(
                title: "Breaking Bad",
                description: "A high school chemistry teacher turned methamphetamine manufacturer partners with a former student.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/ggFHVNu6YYI5L9pCfOacjizRGt.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/ggFHVNu6YYI5L9pCfOacjizRGt.jpg",
                year: 2008,
                rating: 9.5,
                duration: "49 min",
                type: .tvShow,
                genres: [.drama, .thriller],
                cast: ["Bryan Cranston", "Aaron Paul", "Anna Gunn"],
                director: "Vince Gilligan",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
                isFeatured: false
            ),
            ContentEntity(
                title: "The Shawshank Redemption",
                description: "Two imprisoned men bond over a number of years, finding solace and eventual redemption through acts of common decency.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/q6y0Go1tsGEsmtFryDOJo3dEmqu.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/q6y0Go1tsGEsmtFryDOJo3dEmqu.jpg",
                year: 1994,
                rating: 9.3,
                duration: "142 min",
                type: .movie,
                genres: [.drama],
                cast: ["Tim Robbins", "Morgan Freeman", "Bob Gunton"],
                director: "Frank Darabont",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
                isFeatured: false
            ),
            
            // Thriller
            ContentEntity(
                title: "Inception",
                description: "A thief who steals corporate secrets through dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg",
                year: 2010,
                rating: 8.8,
                duration: "148 min",
                type: .movie,
                genres: [.thriller, .sciFi, .action],
                cast: ["Leonardo DiCaprio", "Marion Cotillard", "Tom Hardy"],
                director: "Christopher Nolan",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                isFeatured: false
            ),
            ContentEntity(
                title: "Mindhunter",
                description: "Set in the late 1970s, two FBI agents are tasked with interviewing serial killers to solve open cases.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/22r5qIGxMvNH7s7gV7jTKl6L9oJ.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/22r5qIGxMvNH7s7gV7jTKl6L9oJ.jpg",
                year: 2017,
                rating: 8.6,
                duration: "60 min",
                type: .tvShow,
                genres: [.thriller, .drama],
                cast: ["Jonathan Groff", "Holt McCallany", "Anna Torv"],
                director: "Joe Penhall",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
                isFeatured: false
            ),
            
            // Horror
            ContentEntity(
                title: "The Haunting of Hill House",
                description: "Flashing between past and present, a fractured family confronts haunting memories of their old home and the terrifying events that drove them from it.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/wi8x3dmiQmp8t7nboQ3Yz3vqClB.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/wi8x3dmiQmp8t7nboQ3Yz3vqClB.jpg",
                year: 2018,
                rating: 8.6,
                duration: "57 min",
                type: .tvShow,
                genres: [.horror, .drama],
                cast: ["Michiel Huisman", "Carla Gugino", "Henry Thomas"],
                director: "Mike Flanagan",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
                isFeatured: false
            ),
            
            // Sci-Fi
            ContentEntity(
                title: "Interstellar",
                description: "A team of explorers travel through a wormhole in space in an attempt to ensure humanity's survival.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg",
                year: 2014,
                rating: 8.6,
                duration: "169 min",
                type: .movie,
                genres: [.sciFi, .drama],
                cast: ["Matthew McConaughey", "Anne Hathaway", "Jessica Chastain"],
                director: "Christopher Nolan",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                isFeatured: false
            ),
            ContentEntity(
                title: "Black Mirror",
                description: "An anthology series exploring a twisted, high-tech multiverse where humanity's greatest innovations and darkest instincts collide.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/5TR6G2VXj7Xu8s5Te11NC8GVh4T.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/5TR6G2VXj7Xu8s5Te11NC8GVh4T.jpg",
                year: 2011,
                rating: 8.8,
                duration: "60 min",
                type: .tvShow,
                genres: [.sciFi, .thriller, .drama],
                cast: ["Various"],
                director: "Charlie Brooker",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4",
                isFeatured: false
            ),
            
            // Romance
            ContentEntity(
                title: "The Notebook",
                description: "A poor yet passionate young man falls in love with a rich young woman, giving her a sense of freedom, but they are soon separated because of their social differences.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/rNzQyW4f8B8cQeg7Dg3h6Qycvwx.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/rNzQyW4f8B8cQeg7Dg3h6Qycvwx.jpg",
                year: 2004,
                rating: 7.8,
                duration: "123 min",
                type: .movie,
                genres: [.romance, .drama],
                cast: ["Ryan Gosling", "Rachel McAdams", "James Garner"],
                director: "Nick Cassavetes",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4",
                isFeatured: false
            ),
            
            // Documentary
            ContentEntity(
                title: "Planet Earth",
                description: "Emmy Award-winning, 11 episodes, five years in the making, the most expensive nature documentary series ever commissioned by the BBC.",
                thumbnailURL: "https://image.tmdb.org/t/p/w500/2iLU5v3y7E3zX4r0K4w3q3Y5J3x.jpg",
                posterURL: "https://image.tmdb.org/t/p/w780/2iLU5v3y7E3zX4r0K4w3q3Y5J3x.jpg",
                year: 2006,
                rating: 9.4,
                duration: "50 min",
                type: .tvShow,
                genres: [.documentary],
                cast: ["David Attenborough"],
                director: "Alastair Fothergill",
                videoURL: "https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4",
                isFeatured: false
            )
        ]
    }
}

