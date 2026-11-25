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
            url: "https://pagesuite-builds.s3.eu-west-1.amazonaws.com/spm/psreader/26.9.0/PSReader.xcframework.zip",
            checksum: "c412a6a3be99745e224ddb607dc5328279d27948edc8da301bc84df51c3ce4f1"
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
