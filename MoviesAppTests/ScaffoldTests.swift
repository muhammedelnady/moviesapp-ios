import XCTest

final class ScaffoldTests: XCTestCase {
    private var repoRoot: URL {
        URL(fileURLWithPath: #filePath)
            .deletingLastPathComponent()  // MoviesAppTests
            .deletingLastPathComponent()  // ios/
    }

    func testSecretsNotBundled() {
        let path = Bundle.main.path(forResource: "Secrets", ofType: "xcconfig")
        XCTAssertNil(path, "Secrets.xcconfig must NOT be bundled; values come from build config")
    }

    func testSecretsTemplateIsCommitted() {
        let template = repoRoot
            .appendingPathComponent("MoviesApp/Resources/Secrets.example.xcconfig")
        XCTAssertTrue(
            FileManager.default.fileExists(atPath: template.path),
            "Secrets.example.xcconfig must be committed so a fresh clone can build"
        )
    }

    /// The template existing on disk is not enough — the app target's base
    /// configuration must actually point at it. If this ever regresses to the
    /// gitignored `Secrets.xcconfig`, every fresh clone breaks.
    func testAppTargetBaseConfigurationPointsAtCommittedTemplate() throws {
        let pbxproj = try String(
            contentsOf: repoRoot.appendingPathComponent("MoviesApp.xcodeproj/project.pbxproj"),
            encoding: .utf8
        )

        // PBXFileReference for Secrets.example.xcconfig, captured from its declaration.
        let referencePattern = #"(\w{24}) /\* Secrets\.example\.xcconfig \*/ = \{isa = PBXFileReference"#
        let referenceID = try XCTUnwrap(
            firstCapture(in: pbxproj, pattern: referencePattern),
            "project.pbxproj must declare a PBXFileReference for Secrets.example.xcconfig"
        )

        // The gitignored local file must NOT be the base configuration anywhere.
        let baseConfigs = capturePairs(
            in: pbxproj,
            pattern: #"baseConfigurationReference = (\w{24}) /\* ([^*]+) \*/;"#
        )
        XCTAssertFalse(
            baseConfigs.isEmpty,
            "expected at least one baseConfigurationReference in project.pbxproj"
        )
        for (id, name) in baseConfigs {
            XCTAssertEqual(
                id, referenceID,
                "base configuration points at \(name); it must point at the committed Secrets.example.xcconfig"
            )
        }
    }

    private func firstCapture(in text: String, pattern: String) -> String? {
        firstGroupMatches(in: text, pattern: pattern).first
    }

    private func firstGroupMatches(in text: String, pattern: String) -> [String] {
        guard let regex = try? NSRegularExpression(pattern: pattern) else { return [] }
        let ns = text as NSString
        return regex.matches(in: text, range: NSRange(location: 0, length: ns.length)).compactMap { match in
            guard match.numberOfRanges >= 2, let range = Range(match.range(at: 1), in: text) else { return nil }
            return String(text[range])
        }
    }

    private func capturePairs(in text: String, pattern: String) -> [(String, String)] {
        guard let regex = try? NSRegularExpression(pattern: pattern) else { return [] }
        let ns = text as NSString
        return regex.matches(in: text, range: NSRange(location: 0, length: ns.length)).compactMap { match in
            guard match.numberOfRanges >= 3,
                  let idRange = Range(match.range(at: 1), in: text),
                  let nameRange = Range(match.range(at: 2), in: text)
            else { return nil }
            return (String(text[idRange]), String(text[nameRange]))
        }
    }
}
