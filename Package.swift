// swift-tools-version: 6.0
import PackageDescription

let package = Package(
  name: "LevelPlay-Smaato-Adapter-Swift-Package",
  platforms: [.iOS(.v12)],
  products: [
    .library(name: "SmaatoAdapter", targets: ["SmaatoAdapter"]),
  ],
  dependencies: [
    .package(url: "https://github.com/vervegroup/Smaato-ios-sdk-standalone", exact: "23.3.0"),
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
      url: "https://raw.githubusercontent.com/ironsource-mobile/iOS-adapters/master/smaato-adapter/5.8.0/ISSmaatoAdapter5.8.0.zip",
      checksum: "68be70c27941c4795f3aa75d56124f62bd19a99ed8be09bfab41a035006c52da"
    )
  ]
)
