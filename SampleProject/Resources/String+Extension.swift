import Foundation

extension String {
    /// Removes URI template parts, e.g. `{?productsPerPage}`
    func removingURITemplate() -> String {
        if let index = self.firstIndex(of: "{") {
            return String(self[..<index])
        }
        return self
    }
}
