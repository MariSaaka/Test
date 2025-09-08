import Foundation

private enum Constants {
    static let baseURL = "https://content.viaplay.com/ios-se"
}

protocol PageRepositoryProtocol {
    func fetch(url: String) async throws -> SectionDetail
}

final class PageRepository: PageRepositoryProtocol {
    let apiClient: APIClientProtocol
    
    private let url: URL?
    
    init(apiClient: APIClientProtocol = APIClient()) {
        self.apiClient = apiClient
        self.url = URL(string:Constants.baseURL)
    }
    
    func fetch(url: String) async throws -> SectionDetail {
        guard let url = URL(string:url) else { throw URLError(.badURL) }
        
        let response: SectionDetail = try await apiClient.fetch(url: url)
        return response
    }
    
}
