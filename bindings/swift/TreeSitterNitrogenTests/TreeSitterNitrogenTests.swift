import XCTest
import SwiftTreeSitter
import TreeSitterNitrogen

final class TreeSitterNitrogenTests: XCTestCase {
    func testCanLoadGrammar() throws {
        let parser = Parser()
        let language = Language(language: tree_sitter_nitrogen())
        XCTAssertNoThrow(try parser.setLanguage(language),
                         "Error loading Nitrogen grammar")
    }
}
