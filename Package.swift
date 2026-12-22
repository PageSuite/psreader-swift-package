// swift-tools-version: 6.4.2

import PackageDescription

let package = Package(
    name: "PSReaderSDK",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "PSReaderSDK", targets: ["PSReaderSDK"])
    ],
    dependencies: [
        .package(
            url: "https://github.com/pdftron/pdftron-swift-package.git",
            exact: "11.5.85515"
        )
    ],
    targets: [
        .binaryTarget(
            name: "PSReaderBinary",
            url: "https://pagesuite-builds.s3.eu-west-1.amazonaws.com/spm/psreader/26.11.0/PSReader.xcframework.zip",
            checksum: "f4076308b5da0cb7f6ea489ab35c0083544a37e7339fe39a764750663c4b4da4"
        ),
        .target(
            name: "PSReaderSDK",
            dependencies: [
                "PSReaderBinary",
                .product(name: "PDFTron", package: "pdftron-swift-package")
            ],
            path: "PSReaderSDKWrapper"
        )
    ]
)
