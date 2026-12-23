// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "IDentityMediumSDK",
    platforms: [
        .iOS("15.6")
    ],
    products: [
        .library(name: "IDentityMediumSDK", targets: ["IDentityMediumSDKTarget"]),
        .library(name: "IDentityMediumModels", targets: ["IDentityMediumModelsTarget"]),
        .library(name: "IDentityMediumNFC", targets: ["IDentityMediumNFCTarget"]),
        .library(name: "SignatureCaptureMediumSDK", targets: ["SignatureCaptureMediumSDKTarget"]),
        .library(name: "VoiceCaptureMediumSDK", targets: ["VoiceCaptureMediumSDKTarget"]),
        .library(name: "FingerPrintCaptureMediumSDK", targets: ["FingerPrintCaptureMediumSDKTarget"])
    ],
    targets: [
        // These targets link the binary frameworks and the external dependencies together.
        .target(
            name: "IDentityMediumSDKTarget",
            dependencies: [
                "IDentityMediumSDK",
                "IDCaptureMedium",
                "SelfieCaptureMedium"
            ],
            path: "Sources/IDentityMedium"
        ),
        .target(
            name: "IDentityMediumModelsTarget",
            dependencies: ["IDentityMediumModels"],
            path: "Sources/IDentityMediumModels"
        ),
        .target(
            name: "IDentityMediumNFCTarget",
            dependencies: ["IDentityMediumNFC"],
            path: "Sources/IDentityMediumNFC"
        ),
        .target(
            name: "SignatureCaptureMediumSDKTarget",
            dependencies: ["SignatureCaptureMedium"],
            path: "Sources/SignatureCaptureMedium"
        ),
        .target(
            name: "VoiceCaptureMediumSDKTarget",
            dependencies: ["VoiceCaptureMedium"],
            path: "Sources/VoiceCaptureMedium"
        ),
        .target(
            name: "FingerPrintCaptureMediumSDKTarget",
            dependencies: ["FingerPrintCaptureMedium"],
            path: "Sources/FingerPrintCaptureMedium"
        ),

        // --- Binary Targets (Medium) ---
        .binaryTarget(name: "IDentityMediumSDK", url: "https://github.com/idmission/ios-sdk-releases/releases/download/medium-11.1.25.2.1/IDentityMediumSDK.zip", checksum: "255cf57d8309497d98b6c9d0812a0b27c7969d40ed72cb33046f031cf834dfed"),
        .binaryTarget(name: "IDCaptureMedium", url: "https://github.com/idmission/ios-sdk-releases/releases/download/medium-11.1.25.2.1/IDCaptureMedium.zip", checksum: "a6cdca36d18c3b6817edf84410c4c33c4d7a24b9bab30c82e904af69a97756ee"),
        .binaryTarget(name: "SelfieCaptureMedium", url: "https://github.com/idmission/ios-sdk-releases/releases/download/medium-11.1.25.2.1/SelfieCaptureMedium.zip", checksum: "e968c7abafdef3b715330f8bc61368f47eb846d6d1bd11c5146ef6419aa183b1"),
        .binaryTarget(name: "IDentityMediumModels", url: "https://github.com/idmission/ios-sdk-releases/releases/download/medium-11.1.25.2.1/IDentityMediumModels.zip", checksum: "85e0061a00bbe96d79d9c425b20adea80185c48eb6480734772aeb45f233b4db"),
        .binaryTarget(name: "IDentityMediumNFC", url: "https://github.com/idmission/ios-sdk-releases/releases/download/medium-11.1.25.2.1/IDentityMediumNFC.zip", checksum: "37ef864e6ed172336509697a85674c472ad920fd838adf0081946311d257044e"),
        .binaryTarget(name: "SignatureCaptureMedium", url: "https://github.com/idmission/ios-sdk-releases/releases/download/medium-11.1.25.2.1/SignatureCaptureMedium.zip", checksum: "1beff792db4b915176a1ca50b0faa2df9c2c078736ec1579c49c6028c634c247"),
        .binaryTarget(name: "VoiceCaptureMedium", url: "https://github.com/idmission/ios-sdk-releases/releases/download/medium-11.1.25.2.1/VoiceCaptureMedium.zip", checksum: "c38aa512fa6caf28e70d8e0f2b83e5061b73ecfe4634ae864aa04617bd7b19d4"),
        .binaryTarget(name: "FingerPrintCaptureMedium", url: "https://github.com/idmission/ios-sdk-releases/releases/download/medium-11.1.25.2.1/FingerPrintCaptureMedium.zip", checksum: "a5c6fe1a155a54b02ba4585a75fdb7222c3f8786ba78b6b01a335baff9995d2e")
    ]
)
