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
            url: "https://pagesuite-builds.s3.eu-west-1.amazonaws.com/spm/psreader/26.10.0/PSReader.xcframework.zip",
            checksum: "6020a68731c272b32db584aadda8265fdb086296d56cf1dbc4342baeb01fc08c"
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
