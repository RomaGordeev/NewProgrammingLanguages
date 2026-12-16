import Foundation
import CoreFoundation

func escape(_ s: String) throws -> String {
    for scalar in s.unicodeScalars {
        let v = scalar.value
        if !(v == 9 || v == 10 || v == 13 || (v >= 32 && v <= 0xD7FF) || (v >= 0xE000 && v <= 0xFFFD) || (v >= 0x10000 && v <= 0x10FFFF)) {
            throw NSError(domain: "Invalid XML character", code: 1)
        }
    }
    return s.replacingOccurrences(of: "&", with: "&amp;")
        .replacingOccurrences(of: "<", with: "&lt;")
        .replacingOccurrences(of: ">", with: "&gt;")
        .replacingOccurrences(of: "\"", with: "&quot;")
        .replacingOccurrences(of: "'", with: "&apos;")
        .replacingOccurrences(of: "\r", with: "&#13;")
        .replacingOccurrences(of: "\n", with: "&#10;")
        .replacingOccurrences(of: "\t", with: "&#9;")
}
func xml(_ value: Any) throws -> String {
    if let object = value as? [String: Any] {
        let entries = try object.keys.sorted().map { key in
            "<entry key=\"\(try escape(key))\">\(try xml(object[key]!))</entry>"
        }
        return "<object>" + entries.joined() + "</object>"
    }
    if let array = value as? [Any] { return "<array>" + (try array.map { "<item>\(try xml($0))</item>" }).joined() + "</array>" }
    if value is NSNull { return "<null/>" }
    if let n = value as? NSNumber {
        if CFGetTypeID(n) == CFBooleanGetTypeID() { return "<boolean>\(n.boolValue)</boolean>" }
        return "<number>\(n.stringValue)</number>"
    }
    if let text = value as? String { return "<string>\(try escape(text))</string>" }
    throw NSError(domain: "Unsupported JSON value", code: 2)
}
let args = CommandLine.arguments
let src = args.count > 1 ? args[1] : "input.json"
let dst = args.count > 2 ? args[2] : "output.xml"
do {
    let input = try Data(contentsOf: URL(fileURLWithPath: src))
    let value = try JSONSerialization.jsonObject(with: input, options: [.fragmentsAllowed])
    let output = "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<json>\(try xml(value))</json>\n"
    try output.write(toFile: dst, atomically: true, encoding: .utf8)
    print("Converted to \(dst)")
} catch { FileHandle.standardError.write(Data("Error: \(error)\n".utf8)); exit(1) }
