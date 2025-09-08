import XCTest
@testable import SampleProject

@MainActor
final class FetchSectionsUseCaseTests: XCTestCase {
    private var repositoryMock: MockPageRepository!
    private var fetchSectionsUseCase: FetchSectionsUseCase!
    
    
    override func setUp() {
        super.setUp()
        repositoryMock = MockPageRepository()
        fetchSectionsUseCase = FetchSectionsUseCase(repository: repositoryMock)
    }
    
    override func tearDown() {
            repositoryMock = nil
            fetchSectionsUseCase = nil
            super.tearDown()
        }
    
    
    func testFetchSections_Success() async throws {
        // Given
        let expectedSection = SectionDetail(
            title: "Expected Title",
            description: "Expected Description",
            links: Links(
                viaplaySections: [
                    ChannelSectionModel(
                        id: "123",
                        title: "Sports Section",
                        href: "https://example.com",
                        type: "vod",
                        sectionSort: 1,
                        name: "sports",
                        templated: false
                    )
                ]
            )
        )
        
        repositoryMock.shouldThrowError = false
        repositoryMock.mockSectionDetail = expectedSection
        
        // When
        let result = try await fetchSectionsUseCase(url: "https://example.com")
        
        // Then
        XCTAssertEqual(result.title, expectedSection.title, "The returned section title should match the expected title")
        XCTAssertEqual(result.description, expectedSection.description, "The returned section description should match the expected description")
        XCTAssertEqual(result.links.viaplaySections.count, expectedSection.links.viaplaySections.count, "The number of viaplay sections should match")
        XCTAssertEqual(result.links.viaplaySections.first?.id, expectedSection.links.viaplaySections.first?.id, "The viaplay section id should match")
        XCTAssertEqual(result.links.viaplaySections.first?.title, expectedSection.links.viaplaySections.first?.title, "The viaplay section title should match")
    }
    
    func testFetchSections_Failure() async {
        // Given
        repositoryMock.shouldThrowError = true
        repositoryMock.mockError = NSError(domain: "MockErrorDomain", code: 404, userInfo: [NSLocalizedDescriptionKey: "Not Found"])
        
        // When / Then
        do {
            _ = try await fetchSectionsUseCase(url: "https://example.com")
            XCTFail("Expected fetchSectionsUseCase to throw, but it succeeded")
        } catch {
            let nsError = error as NSError
            XCTAssertEqual(nsError.domain, "MockErrorDomain", "The error domain should match the mock error domain")
            XCTAssertEqual(nsError.code, 404, "The error code should match the mock error code")
            XCTAssertEqual(nsError.localizedDescription, "Not Found", "The error description should match the mock error description")
        }
    }
}
