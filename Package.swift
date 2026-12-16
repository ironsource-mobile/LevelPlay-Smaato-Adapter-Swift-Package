// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "LevelPlay-Smaato-Adapter-Swift-Package",
  platforms: [.iOS(.v12)],
  products: [
    .library(name: "SmaatoAdapter", targets: ["SmaatoAdapter"]),
  ],
  dependencies: [
    .package(url: "https://github.com/vervegroup/Smaato-ios-sdk-standalone", exact: "23.3.1"),
    .package(url: "https://github.com/ironsource-mobile/LevelPlay-Swift-Package", "9.0.0"..<"10.0.0"),
  ],
  targets: [
    .target(
      name: "SmaatoAdapter",
      dependencies: [
        "SmaatoAdapterSDK",
        .product(name: "SmaatoSDK", package: "Smaato-ios-sdk-standalone"),
        .product(name: "UnityMediationSDK", package: "LevelPlay-Swift-Package"),
      ]
    ),
    .binaryTarget(
      name: "SmaatoAdapterSDK",
      url: "https://raw.githubusercontent.com/ironsource-mobile/iOS-adapters/master/smaato-adapter/5.9.0/ISSmaatoAdapter5.9.0.zip",
      checksum: "2aa9c0402b9ceae6a68294a3702de175febaafbf5377a712fbf0640498de3645"
    )
  ]
)
