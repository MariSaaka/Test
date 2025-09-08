import Foundation
import SwiftUI

struct SectionDetail: Decodable {
    let title: String
    let description: String
    let links: Links
    
    enum CodingKeys: String, CodingKey {
        case title
        case description
        case links = "_links"
    }
}

struct Links: Decodable {
    let viaplaySections: [ChannelSectionModel]
    
    enum CodingKeys: String, CodingKey {
        case viaplaySections = "viaplay:sections"
    }
}


struct ChannelSectionModel: Identifiable, Decodable {
    let id: String
    let title: String
    let href: String
    let type: String
    let sectionSort: Int
    let name: String
    let templated: Bool
}
