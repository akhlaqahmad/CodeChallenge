import Foundation

class DataLoader {
    static func loadJson<Value: Decodable>(_ type: Value.Type = Value.self, fileName: String) throws -> Value {
        let path = Bundle(for: self).path(forResource: fileName, ofType: "json")
        let data = try! Data(contentsOf: URL(fileURLWithPath: path!))
        return try! JSONDecoder().decode(type, from: data)
    }
}
