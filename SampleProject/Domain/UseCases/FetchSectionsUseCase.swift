import Foundation

protocol FetchSectionsUseCaseProtocol {
    func callAsFunction(url: String) async throws -> SectionDetail
}

final class FetchSectionsUseCase: FetchSectionsUseCaseProtocol {
    private let repository: PageRepositoryProtocol

    init(repository: PageRepositoryProtocol) {
        self.repository = repository
    }
    
    func callAsFunction(url: String) async throws -> SectionDetail {
        let pageDetail = try await repository.fetch(url: url)
        return pageDetail
    }
}
