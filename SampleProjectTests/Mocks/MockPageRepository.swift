import XCTest
@testable import SampleProject

final class MockPageRepository: PageRepositoryProtocol {
    
    /// Determines whether the fetch call should succeed or throw an error.
    var shouldThrowError = false
    
    /// The mock `SectionDetail` to return when the fetch succeeds.
    var mockSectionDetail: SectionDetail = SectionDetail(title: "title", description: "descriprion", links: Links(viaplaySections: [ChannelSectionModel(id: "id", title: "title", href: "url", type: "vod", sectionSort: 1, name: "sports", templated: true)]))
    
    /// An optional error to throw when `shouldThrowError` is set to `true`.
    var mockError: Error = NSError(domain: "MockPageRepository", code: 1, userInfo: [NSLocalizedDescriptionKey: "Mock fetch error"])
    
    func fetch(url: String) async throws -> SectionDetail {
        if shouldThrowError {
            throw mockError
        }
        return mockSectionDetail
    }
}
