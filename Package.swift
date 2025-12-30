// swift-tools-version:5.3

import Foundation
import PackageDescription

var sources = ["src/parser.c"]
if FileManager.default.fileExists(atPath: "src/scanner.c") {
    sources.append("src/scanner.c")
}

let package = Package(
    name: "TreeSitterNitrogen",
    products: [
        .library(name: "TreeSitterNitrogen", targets: ["TreeSitterNitrogen"]),
    ],
    dependencies: [
        .package(name: "SwiftTreeSitter", url: "https://github.com/tree-sitter/swift-tree-sitter", from: "0.9.0"),
    ],
    targets: [
        .target(
            name: "TreeSitterNitrogen",
            dependencies: [],
            path: ".",
            sources: sources,
            resources: [
                .copy("queries")
            ],
            publicHeadersPath: "bindings/swift",
            cSettings: [.headerSearchPath("src")]
        ),
        .testTarget(
            name: "TreeSitterNitrogenTests",
            dependencies: [
                "SwiftTreeSitter",
                "TreeSitterNitrogen",
            ],
            path: "bindings/swift/TreeSitterNitrogenTests"
        )
    ],
    cLanguageStandard: .c11
)
