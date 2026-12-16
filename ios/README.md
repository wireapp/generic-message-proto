# Swift Package for iOS

## Updating the generated code

```sh
./ios/update.sh
```

The script builds `protoc` and `protoc-gen-swift` from the swift-protobuf version pinned in `Package.resolved`, so the output doesn't depend on locally installed tools. CI runs the same script and fails if the committed code differs.

To update swift-protobuf, change the pin, regenerate, and commit the results together:

```sh
swift package resolve swift-protobuf --version <version>
./ios/update.sh
```

## Adding the library to a project

To use the generated code add "https://github.com/wireapp/generic-message-proto.git" with min version 1.53.0 to the project.

```Swift
dependencies: [
    .package(url: "https://github.com/wireapp/generic-message-proto.git", from: "1.53.0")
],
targets: [
    .target(
        name: "MyTarget",
        dependencies: [
            .product(name: "GenericMessageProtocol", package: "generic-message-proto")
        ]
    ),
]
```
