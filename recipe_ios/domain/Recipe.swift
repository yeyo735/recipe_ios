import Foundation

struct Recipe: Identifiable, Codable, Hashable {
    let id: String
    let name: String
    let description: String
    let ingredients: [String]
    let steps: [String]
    let imageURL: String?
}
