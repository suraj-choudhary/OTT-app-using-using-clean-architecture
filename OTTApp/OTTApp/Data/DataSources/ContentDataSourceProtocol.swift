//
//  ContentDataSourceProtocol.swift
//  OTTApp
//
//  Created by suraj_kumar on 14/11/25.
//

import Foundation
import Combine

protocol ContentDataSourceProtocol {
    func fetchAllContent() -> AnyPublisher<[ContentEntity], Error>
}

