// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "tc-dogrula",
    products: [
        .library(name: "TcDogrula", targets: ["TcDogrula"])
    ],
    targets: [
        .target(name: "TcDogrula", path: "swift/Sources/TcDogrula"),
        .testTarget(
            name: "TcDogrulaTests",
            dependencies: ["TcDogrula"],
            path: "swift/Tests/TcDogrulaTests"
        ),
    ]
)
