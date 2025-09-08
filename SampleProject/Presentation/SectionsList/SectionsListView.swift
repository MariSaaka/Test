import SwiftUI

struct SectionsListView: View {
    @StateObject private var viewModel = SectionsListViewModel()
    
    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                } else if let sectionDetail = viewModel.sectionDetail {
                    List(sectionDetail.links.viaplaySections) { section in
                        NavigationLink(destination: SectionDetailView(href: section.href)) {
                            VStack(alignment: .leading) {
                                Text(section.title)
                                    .font(.headline)
                            }
                        }
                    }
                    .listStyle(.insetGrouped)
                } else {
                    Text("No sections available")
                        .foregroundColor(.red)
                }
            }
        }
        .navigationTitle("Viaplay Sections")
        .task {
            await viewModel.fetch()
        }
    }
}
