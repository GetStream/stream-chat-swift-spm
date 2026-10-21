// swift-tools-version:5.9

import Foundation
import PackageDescription

let package = Package(
    name: "StreamChat",
    defaultLocalization: "en",
    platforms: [
        .iOS(.v11), .macOS(.v10_15)
    ],
    products: [
        .library(
            name: "StreamChat",
            targets: ["StreamChat"]
        ),
        .library(
            name: "StreamChatUI",
            targets: ["StreamChatUI"]
        )
    ],
    targets: [
        .binaryTarget(name: "StreamChat",
                      url: "https://github.com/GetStream/stream-chat-swift/releases/download/4.103.0/StreamChat.zip",
                      checksum: "1f3caf9a6d69b36b0340f1e9b1c727f05e07435219295cd4f21530e664da6168"),
        .binaryTarget(name: "StreamChatUI",
                      url: "https://github.com/GetStream/stream-chat-swift/releases/download/4.103.0/StreamChatUI.zip",
                      checksum: "0fb1d12db531dcbc3a361277a0b8e460bd6b2020ed83992628de6c73f0d42cc2")
    ]
)
