import Foundation

struct JobTitle: Identifiable, Decodable {
    let id: UUID = UUID()
    var title: String
    var role: String
}
