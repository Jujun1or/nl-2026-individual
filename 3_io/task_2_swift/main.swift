import Foundation
let path = "3_io/task_2_swift/words.txt"
let history = "3_io/task_2_swift/history.txt"
let entries = (try? String(contentsOfFile: path, encoding: .utf8))?.split(separator: "\n").compactMap { line -> (String,String)? in
    let fields = line.split(separator: "|", maxSplits: 1).map(String.init)
    return fields.count == 2 ? (fields[0],fields[1]) : nil
} ?? [("hello","привет"),("world","мир")]
var correct = 0
for (word, answer) in entries {
    print("Переведите \(word): ", terminator: "")
    let input = readLine() ?? ""
    if input.trimmingCharacters(in: .whitespacesAndNewlines).lowercased() == answer.lowercased() { correct += 1 }
}
let line = "Верно: \(correct)/\(entries.count) — \(Date())\n"
print(line, terminator: "")
if let data = line.data(using: .utf8) {
    if FileManager.default.fileExists(atPath: history), let handle = FileHandle(forWritingAtPath: history) {
        defer { try? handle.close() }
        _ = try? handle.seekToEnd()
        try? handle.write(contentsOf: data)
    } else {
        try? data.write(to: URL(fileURLWithPath: history))
    }
}
