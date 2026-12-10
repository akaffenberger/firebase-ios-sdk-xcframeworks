// swift-tools-version:5.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "Firebase",
  platforms: [.iOS(.v11), .macOS(.v10_12), .tvOS(.v12), .watchOS(.v7)],
  products: [
    .library(
      name: "FirebaseABTesting",
      targets: ["FirebaseABTestingTarget"]
    ),
    .library(
      name: "FirebaseAILogic",
      targets: ["FirebaseAILogicTarget"]
    ),
    .library(
      name: "FirebaseAnalytics",
      targets: ["FirebaseAnalyticsTarget"]
    ),
    .library(
      name: "FirebaseAppCheck",
      targets: ["FirebaseAppCheckTarget"]
    ),
    .library(
      name: "FirebaseAppDistribution",
      targets: ["FirebaseAppDistributionTarget"]
    ),
    .library(
      name: "FirebaseAuth",
      targets: ["FirebaseAuthTarget"]
    ),
    .library(
      name: "FirebaseCrashlytics",
      targets: ["FirebaseCrashlyticsTarget"]
    ),
    .library(
      name: "FirebaseDatabase",
      targets: ["FirebaseDatabaseTarget"]
    ),
    .library(
      name: "FirebaseFirestore",
      targets: ["FirebaseFirestoreTarget"]
    ),
    .library(
      name: "FirebaseFunctions",
      targets: ["FirebaseFunctionsTarget"]
    ),
    .library(
      name: "FirebaseInAppMessaging",
      targets: ["FirebaseInAppMessagingTarget"]
    ),
    .library(
      name: "FirebaseMessaging",
      targets: ["FirebaseMessagingTarget"]
    ),
    .library(
      name: "FirebasePerformance",
      targets: ["FirebasePerformanceTarget"]
    ),
    .library(
      name: "FirebaseRemoteConfig",
      targets: ["FirebaseRemoteConfigTarget"]
    ),
    .library(
      name: "FirebaseStorage",
      targets: ["FirebaseStorageTarget"]
    )
  ],
  dependencies: [
  ],
  targets: [
    .target(
      name: "Firebase",
      publicHeadersPath: "./"
    ),
    .target(
      name: "FirebaseABTestingTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting"
      ],
      path: "Sources/FirebaseABTesting"
    ),
    .target(
      name: "FirebaseAILogicTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_AppCheckCore",
        "_FirebaseAILogic",
        "_FirebaseAppCheck",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        .target(name: "_RecaptchaInterop", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAILogic"
    ),
    .target(
      name: "FirebaseAnalyticsTarget",
      dependencies: [
        "Firebase",
        "_FBLPromises",
        "_FirebaseAnalytics",
        "_FirebaseCore",
        "_FirebaseCoreInternal",
        "_FirebaseInstallations",
        .target(name: "_GoogleAdsOnDeviceConversion", condition: .when(platforms: [.iOS])),
        "_GoogleAppMeasurement",
        "_GoogleAppMeasurementIdentitySupport",
        "_GoogleUtilities",
        "_nanopb"
      ],
      path: "Sources/FirebaseAnalytics"
    ),
    .target(
      name: "FirebaseAppCheckTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_AppCheckCore",
        "_FirebaseAppCheck",
        "_FirebaseAppCheckInterop",
        .target(name: "_RecaptchaInterop", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAppCheck"
    ),
    .target(
      name: "FirebaseAppDistributionTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        .target(name: "_FirebaseAppDistribution", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAppDistribution"
    ),
    .target(
      name: "FirebaseAuthTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuth",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        "_GTMSessionFetcher",
        .target(name: "_RecaptchaInterop", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseAuth"
    ),
    .target(
      name: "FirebaseCrashlyticsTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseCoreExtension",
        "_FirebaseCrashlytics",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSessions",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebaseCrashlytics",
      exclude: [
        "run",
        "upload-symbols"
      ]
    ),
    .target(
      name: "FirebaseDatabaseTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseDatabase",
        "_FirebaseSharedSwift",
        "_leveldb"
      ],
      path: "Sources/FirebaseDatabase"
    ),
    .target(
      name: "FirebaseFirestoreTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_absl",
        "_FirebaseAppCheckInterop",
        "_FirebaseCoreExtension",
        "_FirebaseFirestore",
        "_FirebaseFirestoreInternal",
        "_FirebaseSharedSwift",
        "_grpc",
        "_grpcpp",
        "_leveldb",
        "_openssl_grpc"
      ],
      path: "Sources/FirebaseFirestore"
    ),
    .target(
      name: "FirebaseFunctionsTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        "_FirebaseFunctions",
        "_FirebaseMessagingInterop",
        "_FirebaseSharedSwift",
        "_GTMSessionFetcher"
      ],
      path: "Sources/FirebaseFunctions"
    ),
    .target(
      name: "FirebaseInAppMessagingTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        .target(name: "_FirebaseInAppMessaging", condition: .when(platforms: [.iOS]))
      ],
      path: "Sources/FirebaseInAppMessaging"
    ),
    .target(
      name: "FirebaseMessagingTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseMessaging",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebaseMessaging"
    ),
    .target(
      name: "FirebasePerformanceTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        "_FirebaseCoreExtension",
        .target(name: "_FirebasePerformance", condition: .when(platforms: [.iOS, .tvOS])),
        "_FirebaseRemoteConfig",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSessions",
        "_FirebaseSharedSwift",
        "_GoogleDataTransport"
      ],
      path: "Sources/FirebasePerformance"
    ),
    .target(
      name: "FirebaseRemoteConfigTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseABTesting",
        "_FirebaseRemoteConfig",
        "_FirebaseRemoteConfigInterop",
        "_FirebaseSharedSwift"
      ],
      path: "Sources/FirebaseRemoteConfig"
    ),
    .target(
      name: "FirebaseStorageTarget",
      dependencies: [
        "Firebase",
        "FirebaseAnalyticsTarget",
        "_FirebaseAppCheckInterop",
        "_FirebaseAuthInterop",
        "_FirebaseCoreExtension",
        "_FirebaseStorage",
        "_GTMSessionFetcher"
      ],
      path: "Sources/FirebaseStorage"
    ),
    .binaryTarget(
      name: "_absl",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_absl.xcframework.zip",
      checksum: "4a5d88f5151d7961e558be006f2f611667d638a0b87b50182be4888fe3c638ad"
    ),
    .binaryTarget(
      name: "_AppCheckCore",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_AppCheckCore.xcframework.zip",
      checksum: "c59664db5db3fbdda9c5004acaf5a21f044d4d9d73595f7649a65d18cfbfa3a6"
    ),
    .binaryTarget(
      name: "_FBLPromises",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FBLPromises.xcframework.zip",
      checksum: "aed764dbadba45b507256addce3e9ed9d9f3fc13cb1e362ee05e38ba401030bc"
    ),
    .binaryTarget(
      name: "_FirebaseABTesting",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseABTesting.xcframework.zip",
      checksum: "1fd8c1c2b9f675f6429ba5d7f03887d636301aad12103694985acabad477546e"
    ),
    .binaryTarget(
      name: "_FirebaseAILogic",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAILogic.xcframework.zip",
      checksum: "ef8a0bda2b287ce13a0e3a02ee007aaa01ca474d883963c8dd4bb1abbc810a57"
    ),
    .binaryTarget(
      name: "_FirebaseAnalytics",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAnalytics.xcframework.zip",
      checksum: "462d6508f5ba16bd43d53b924ad09d1e26152f380d3773b90eafcdb73be1871d"
    ),
    .binaryTarget(
      name: "_FirebaseAppCheck",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAppCheck.xcframework.zip",
      checksum: "a2782f2329d18eddf612b37ec0ee773be7651443c9f74f50edeaaf2b7c516809"
    ),
    .binaryTarget(
      name: "_FirebaseAppCheckInterop",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAppCheckInterop.xcframework.zip",
      checksum: "d92596bb5c5a300fa926a5cf8d4365dc36fa0b17d8ddb5ae4b079d6428baadfd"
    ),
    .binaryTarget(
      name: "_FirebaseAppDistribution",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAppDistribution.xcframework.zip",
      checksum: "2eefc998b1e447604ebb71f5f59edf71de5c8f423892312b450c6ae31f347272"
    ),
    .binaryTarget(
      name: "_FirebaseAuth",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAuth.xcframework.zip",
      checksum: "8f9dc9c17f5748c98c5d5c384d6b047ace6cf02da1d9be10f5faa0b46a12238e"
    ),
    .binaryTarget(
      name: "_FirebaseAuthInterop",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseAuthInterop.xcframework.zip",
      checksum: "af4f4bdcb5b80be9f4803d7ea167c9898cbc9e8af8b0137f691e9da863781078"
    ),
    .binaryTarget(
      name: "_FirebaseCore",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCore.xcframework.zip",
      checksum: "6c95c7762a7fb6d8f11f6010f06036f4c8f9320c375de971435d805a2d3aa74b"
    ),
    .binaryTarget(
      name: "_FirebaseCoreExtension",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCoreExtension.xcframework.zip",
      checksum: "b46300e9dbe0ac4283443500d426e1531f03febb4b924d036ab0f1ef0b88386d"
    ),
    .binaryTarget(
      name: "_FirebaseCoreInternal",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCoreInternal.xcframework.zip",
      checksum: "f5f409d31e0c4e3975f4c9899dcf17c1f421737df2f3dde5e687a8bbeb87fe15"
    ),
    .binaryTarget(
      name: "_FirebaseCrashlytics",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseCrashlytics.xcframework.zip",
      checksum: "e366b55f06de950d392d1b3bc9ca5703fe773021ae80a44b7da76a8dc7eeacc8"
    ),
    .binaryTarget(
      name: "_FirebaseDatabase",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseDatabase.xcframework.zip",
      checksum: "116a51f764d39d6ff5ca96591d38725ae8ebfe65d79e76e804a5d77ed5dd7329"
    ),
    .binaryTarget(
      name: "_FirebaseFirestore",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseFirestore.xcframework.zip",
      checksum: "00d9b9d87f693fdca22e42f685f14b6e83267ccece22fad594cec3b3015bfb51"
    ),
    .binaryTarget(
      name: "_FirebaseFirestoreInternal",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseFirestoreInternal.xcframework.zip",
      checksum: "bc8cd45a0e4a588a6a34753859c13c992a5111d0ef56277f9942b2379c3932c7"
    ),
    .binaryTarget(
      name: "_FirebaseFunctions",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseFunctions.xcframework.zip",
      checksum: "f433ef4d15bbb7c59d8f7bba8d935788c09e08ad9423f4d826866626d8652c4d"
    ),
    .binaryTarget(
      name: "_FirebaseInAppMessaging",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseInAppMessaging.xcframework.zip",
      checksum: "7c7f74595b1788b8e60f6430763e6706fd2910be0408b9c53f4a410451d81dd3"
    ),
    .binaryTarget(
      name: "_FirebaseInstallations",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseInstallations.xcframework.zip",
      checksum: "66e56357fb09f477ef5292d5826dc339994f08b2a9fe12e1eb7f8c7c86b37bcb"
    ),
    .binaryTarget(
      name: "_FirebaseMessaging",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseMessaging.xcframework.zip",
      checksum: "77380008f9ee95e81dd8847be9cbfff517c67c1637695d6aea4f58462e0e69e2"
    ),
    .binaryTarget(
      name: "_FirebaseMessagingInterop",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseMessagingInterop.xcframework.zip",
      checksum: "63b15d5f98a7206dd3bdbf2ba74aef60cbc453001f3ea9427e6c17e21f0022eb"
    ),
    .binaryTarget(
      name: "_FirebasePerformance",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebasePerformance.xcframework.zip",
      checksum: "9c03cc84e68ec4995a1f4af5ad645f9a5ae5621cf76b9f20f1a3820e6626df49"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfig",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseRemoteConfig.xcframework.zip",
      checksum: "5a146bb6b3aec3691461a3a4b333e81c14679148837745f681d9424464757b51"
    ),
    .binaryTarget(
      name: "_FirebaseRemoteConfigInterop",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseRemoteConfigInterop.xcframework.zip",
      checksum: "101ff841ddebea9d227c8d20bfa4b74c9879521fc78cd92bfcc2b05052ce1670"
    ),
    .binaryTarget(
      name: "_FirebaseSessions",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseSessions.xcframework.zip",
      checksum: "2046552d103f7779a1e7cda930c59648f826c16b3811378e1e2026724c24947e"
    ),
    .binaryTarget(
      name: "_FirebaseSharedSwift",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseSharedSwift.xcframework.zip",
      checksum: "f7eef38d2a325f8bc695d3e07eee60549b9af493ae42d72c3228507861eacd02"
    ),
    .binaryTarget(
      name: "_FirebaseStorage",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_FirebaseStorage.xcframework.zip",
      checksum: "4f6a69ec0a96a60d6cf5055b2920fa001991d8a29564bf9344f43f5a3a001659"
    ),
    .binaryTarget(
      name: "_GoogleAdsOnDeviceConversion",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAdsOnDeviceConversion.xcframework.zip",
      checksum: "8b9583f1fa4d8ddf0efb4af7d11af7cdae3f9d96043a59714c2035f05d432be0"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurement",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAppMeasurement.xcframework.zip",
      checksum: "4d9d6058181527fee7618c6d4b2bf4e02b03dbebd42d0e5c5b6d480da3e3786d"
    ),
    .binaryTarget(
      name: "_GoogleAppMeasurementIdentitySupport",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleAppMeasurementIdentitySupport.xcframework.zip",
      checksum: "c78a6d95f59726c5c938a36165468cfb608ca9264c6ccc51dcac8a9d3b508f0e"
    ),
    .binaryTarget(
      name: "_GoogleDataTransport",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleDataTransport.xcframework.zip",
      checksum: "3fa7bd94b4cdf40bc5d99fbcae04157abd64d6d0970bf79148dddef01cd8cc09"
    ),
    .binaryTarget(
      name: "_GoogleUtilities",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GoogleUtilities.xcframework.zip",
      checksum: "9b39a28dde03b6a7dc0725f419729a4980bd4ec13514dfa975461ecc044c5a3e"
    ),
    .binaryTarget(
      name: "_grpc",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_grpc.xcframework.zip",
      checksum: "ff901c0152e0347ea51ddfad5532b1d7249af9d406cae6439cd42ceadc782628"
    ),
    .binaryTarget(
      name: "_grpcpp",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_grpcpp.xcframework.zip",
      checksum: "c11d24a0dc7ba30d10da06d10af7782bb7b961aded1193ce104d3f105c255c21"
    ),
    .binaryTarget(
      name: "_GTMSessionFetcher",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_GTMSessionFetcher.xcframework.zip",
      checksum: "65d0fbb05229be42bd19db21767dcf77fc0256a50e818772d33a2a6f6d6b6325"
    ),
    .binaryTarget(
      name: "_leveldb",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_leveldb.xcframework.zip",
      checksum: "4cb36eb98c62c2c21b4ab62617e95b201aa77b225418db7931411874db0395ce"
    ),
    .binaryTarget(
      name: "_nanopb",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_nanopb.xcframework.zip",
      checksum: "1081753badb123aeb0fd6e7252a44b1c68fc67b31d69ff75e48d7e0135c196ca"
    ),
    .binaryTarget(
      name: "_openssl_grpc",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_openssl_grpc.xcframework.zip",
      checksum: "95adf3fe9f03aff16a5387ae29cfd8bbfbf3955768e7178871c4d59c5fdf9972"
    ),
    .binaryTarget(
      name: "_RecaptchaInterop",
      url: "https://github.com/akaffenberger/firebase-ios-sdk-xcframeworks/releases/download/13.3.0/_RecaptchaInterop.xcframework.zip",
      checksum: "526270ae48035485d53019b39fe6551466d8837d4ce11dd6bd27599b1c0786fa"
    )
  ]
)
    