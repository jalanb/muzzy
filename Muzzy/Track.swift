import Foundation

// One song. hue, saturation and brightness are each 0.0 to 1.0.
struct Track: Identifiable {
    let id = UUID()
    let title: String
    let artist: String
    let hue: Double
    let saturation: Double
    let brightness: Double

    // Reads tracks.csv from the app bundle.
    // One track per line: title,artist,hue,saturation,brightness
    // Blank lines and lines starting with # are ignored.
    static func loadAll() -> [Track] {
        guard let url = Bundle.main.url(forResource: "tracks", withExtension: "csv"),
              let text = try? String(contentsOf: url, encoding: .utf8) else {
            return []
        }
        return text.split(whereSeparator: \.isNewline).compactMap { line in
            let parts = line.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces) }
            guard !line.hasPrefix("#"), parts.count == 5,
                  let h = Double(parts[2]), let s = Double(parts[3]), let b = Double(parts[4]) else {
                return nil
            }
            return Track(title: parts[0], artist: parts[1], hue: h, saturation: s, brightness: b)
        }
    }
}
