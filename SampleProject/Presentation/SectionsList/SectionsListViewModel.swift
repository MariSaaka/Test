import Foundation
import SwiftUI

@MainActor
class SectionsListViewModel: ObservableObject {
    @Published var sectionDetail: SectionDetail?
    @Published var isLoading = false
    @Published var errorMessage: String?
    
    private let fetchSectionsUseCase: FetchSectionsUseCaseProtocol
    
    convenience init() {
        let repo = PageRepository()
        let fetchSectionsUseCase = FetchSectionsUseCase(repository: repo)
    
        self.init(fetchSectionsUseCase: fetchSectionsUseCase)
    }
    
    init(fetchSectionsUseCase: FetchSectionsUseCaseProtocol) {
        self.fetchSectionsUseCase = fetchSectionsUseCase
    }
    
    func fetch() async {
        isLoading = true
        
        do {
            let pageDetail = try await fetchSectionsUseCase.callAsFunction(url: "https://content.viaplay.com/ios-se")
            self.isLoading = false
            self.sectionDetail = pageDetail
        } catch {
            self.errorMessage = "Failed to fetch detail: \(error.localizedDescription)"
        }
    }
}
