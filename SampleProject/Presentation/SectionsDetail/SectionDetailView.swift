import SwiftUI

struct SectionDetailView: View {
    let href: String
    @StateObject private var viewModel = SectionDetailViewModel()
    
    var body: some View {
        VStack {
            if viewModel.isLoading {
                ProgressView()
            } else if let detail = viewModel.sectionDetail {
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text(detail.title)
                            .font(.largeTitle)
                            .bold()
                        
                        Text(detail.description)
                            .font(.body)
                            .foregroundColor(.secondary)
                        
                        if !detail.links.viaplaySections.isEmpty {
                            Text("Subsections")
                                .font(.title2)
                                .padding(.top)
                            
                            ForEach(detail.links.viaplaySections) { subSection in
                                NavigationLink(destination: SectionDetailView(href: subSection.href)) {
                                    VStack(alignment: .leading) {
                                        Text(subSection.title)
                                            .font(.headline)
                                        Text(subSection.name)
                                            .font(.subheadline)
                                            .foregroundColor(.secondary)
                                    }
                                    .padding(.vertical, 4)
                                }
                            }
                        }
                    }
                    .padding()
                }
            }
        }
        .navigationTitle(viewModel.sectionDetail?.title ?? "Loading...")
        .task {
            await viewModel.fetch(url: href.removingURITemplate())
        }
    }
}
