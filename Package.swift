// swift-tools-version:5.3
import PackageDescription

// Artifacts moved to a per-platform subdirectory in 3.2.6: spm/ios/ (was spm/).

let package = Package(
    name: "SwitchboardSDK",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(name: "SwitchboardSDK", targets: ["SwitchboardSDK"]),
        .library(name: "SwitchboardUI", targets: ["SwitchboardUI"]),
        .library(name: "SwitchboardAgora", targets: ["SwitchboardAgora"]),
        .library(name: "SwitchboardAmazonIVSLowLatency", targets: ["SwitchboardAmazonIVSLowLatency"]),
        .library(name: "SwitchboardAmazonIVSRealTime", targets: ["SwitchboardAmazonIVSRealTime"]),
        .library(name: "SwitchboardAudioEffects", targets: ["SwitchboardAudioEffects"]),
        // llama.framework is loaded at runtime by SwitchboardLLM.framework
        // (@rpath/llama.framework/llama), so it must be embedded alongside it.
        .library(name: "SwitchboardLLM", targets: ["SwitchboardLLM", "llama"]),
        .library(name: "SwitchboardOnnx", targets: ["SwitchboardOnnx"]),
        .library(name: "SwitchboardOpenAI", targets: ["SwitchboardOpenAI"]),
        .library(name: "SwitchboardRNNoise", targets: ["SwitchboardRNNoise"]),
        .library(name: "SwitchboardSherpa", targets: ["SwitchboardSherpa"]),
        .library(name: "SwitchboardSileroVAD", targets: ["SwitchboardSileroVAD"]),
        .library(name: "SwitchboardSmartTurn", targets: ["SwitchboardSmartTurn"]),
        .library(name: "SwitchboardSuperpowered", targets: ["SwitchboardSuperpowered"]),
        // whisper.framework is loaded at runtime by SwitchboardWhisper.framework
        // (@rpath/whisper.framework/whisper), so it must be embedded alongside it.
        .library(name: "SwitchboardWhisper", targets: ["SwitchboardWhisper", "whisper"])
    ],
    dependencies: [
    ],
    targets: [
        .binaryTarget(
            name: "SwitchboardSDK",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardSDK.xcframework.zip",
            checksum: "a8b8e8bb132a2e05b45d456aa849282d7e4d5e3b74fd407eae6b19d85fdae935"
        ),
        .binaryTarget(
            name: "SwitchboardUI",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardUI.xcframework.zip",
            checksum: "05d32f3b33af29d41314192f99a8ffc88c36b9d76e7c5715e8e05574403732d4"
        ),
        .binaryTarget(
            name: "SwitchboardAudioEffects",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardAudioEffects.xcframework.zip",
            checksum: "df5f04b145362bdc29811e95aa1a115b634d5873871407e177141a5e6d56e5ed"
        ),
        .binaryTarget(
            name: "SwitchboardAgora",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardAgora.xcframework.zip",
            checksum: "c555755ed90a1923cb039fecdac904a113d5f046f1c04813cef1090027379440"
        ),
        .binaryTarget(
            name: "SwitchboardRNNoise",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardRNNoise.xcframework.zip",
            checksum: "9fabffd88edb233be5a99df2ccc8369eef5e9c686404b2e3d5c0be70c5fab1b4"
        ),
        .binaryTarget(
            name: "SwitchboardSuperpowered",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardSuperpowered.xcframework.zip",
            checksum: "6b87602e307fe50e5ab033f9a238ff0274939d14d0e30dd052a00893b65ec446"
        ),
        .binaryTarget(
            name: "SwitchboardAmazonIVSLowLatency",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardAmazonIVSLowLatency.xcframework.zip",
            checksum: "f5e222e51e4f8bcb170e1ae95bd4bacdb3f17eefff75c97edf782efcadbc9da3"
        ),
        .binaryTarget(
            name: "SwitchboardAmazonIVSRealTime",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardAmazonIVSRealTime.xcframework.zip",
            checksum: "75ccd94718fc53a0e64c31d58a1eb62783e8afbf9b42097f60b018e678dbb94b"
        ),
        .binaryTarget(
            name: "SwitchboardLLM",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardLLM.xcframework.zip",
            checksum: "9685dcd10b10a4edd0d3a43bc18db84992d468dcbe08935de6522ebcb511b675"
        ),
        // llama.cpp ships as a separate dynamic framework that SwitchboardLLM.framework
        // loads at runtime (@rpath/llama.framework/llama), so it needs its own binary
        // target for SPM to embed it. ggml is bundled inside llama.framework.
        .binaryTarget(
            name: "llama",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/llama.xcframework.zip",
            checksum: "77954f996f72c4b36f78e87d3acf68235e57ca846c1fa02887f8b3a4e4725613"
        ),
        .binaryTarget(
            name: "SwitchboardOnnx",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardOnnx.xcframework.zip",
            checksum: "559eb6631312bb3fabf5a86e95f6eaa8d0598cc8b3bdcbe789e6d5c154b023a4"
        ),
        .binaryTarget(
            name: "SwitchboardOpenAI",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardOpenAI.xcframework.zip",
            checksum: "7349dc49d25a1ea25698ac96c44654b75c17a0f9a82556f9ba71a0543c7e221f"
        ),
        .binaryTarget(
            name: "SwitchboardSherpa",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardSherpa.xcframework.zip",
            checksum: "deee0737974a6aeb112a71bc7402dcb3e4645c00ac8545d19bfade0d39ac9f7a"
        ),
        .binaryTarget(
            name: "SwitchboardSileroVAD",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardSileroVAD.xcframework.zip",
            checksum: "2f72c93f76b34c0fc60308e757699c723e4d5fb24e251379b3589786c6bb98c6"
        ),
        .binaryTarget(
            name: "SwitchboardWhisper",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardWhisper.xcframework.zip",
            checksum: "1ea64ac6f4dc120dc763e85ee23c1db70cedd80186aa43f08da96940b2ad3d9f"
        ),
        // whisper.cpp ships as a separate dynamic framework that
        // SwitchboardWhisper.framework loads at runtime (@rpath/whisper.framework/whisper),
        // so it needs its own binary target for SPM to embed it.
        .binaryTarget(
            name: "whisper",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/whisper.xcframework.zip",
            checksum: "49ad1ac4f2af8d3f1a3331842bf3648c63eea273f97701f381d8d9d16842ab77"
        ),
        .binaryTarget(
            name: "SwitchboardSmartTurn",
            url: "https://switchboard-sdk-public.s3.amazonaws.com/builds/release/3.4.0/spm/ios/SwitchboardSmartTurn.xcframework.zip",
            checksum: "f53b1db87aaa1289794250606d30083fab1231fb2691b8298d889b38b901f4de"
        ),
    ]
)
