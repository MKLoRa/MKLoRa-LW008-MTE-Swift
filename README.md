# LW008-MTE iOS SDK Guide (Swift)

* This package only supports devices based on LW008-MTE.
* Only the SDK layer is documented here. The package also contains a built-in UI layer, which is not required for SDK integration.

## Contents

| Folder | Description |
| --- | --- |
| `Sources/MKLoRaWANMTESwift/SDK` | SDK layer: scanning, connection, data reading and device configuration |
| `Sources/MKLoRaWANMTESwift/Common` | Shared objects: bundle resource, connect model, notification names |

## Design instructions

* Device communication is divided into two stages: Scanning stage and Connection stage.
* `MKMUSwiftCentralManager` is the global manager: it checks the phone's bluetooth state, listens for state changes, and scans/connects devices.
* `MKMUSwiftInterface`: after the device is connected, device data can be read and configured through the interfaces declared in the SDK layer.

## Scanning Stage

`MKMUSwiftCentralManager` scans and analyzes the advertisement data of LW008-MTE devices.
Each scanned device is reported as a dictionary; all keys and parsing rules are documented in the `MKMUSwiftCentralManager+BLE` file.

## Connection Stage

The device broadcast information indicates whether a password is required when connecting.

1. Password required: `connectPeripheral(_:password:sucBlock:failedBlock:)`
2. No password: `connectPeripheral(_:sucBlock:failedBlock:)`

# Get Started

### Development environment

* Xcode 16 or higher;
* iOS 18.0 or higher (the package declares `platforms: [.iOS(.v18)]`).

### Import to Project

Swift Package Manager

`MKLoRaWANMTESwift` is available through Swift Package Manager. Add the following line to your `Package.swift` dependencies:

```swift
.package(url: "https://github.com/MKLoRa/MKLoRa-LW008-MTE-Swift.git", branch: "main")
```

The package provides two products:

| Product | Contents |
| --- | --- |
| `MKLoRaWANMTESwiftSDK` | SDK layer only: scanning, connection, data reading and device configuration |
| `MKLoRaWANMTESwift` | SDK layer plus the built-in UI layer |

Depend on `MKLoRaWANMTESwiftSDK` if you only need the SDK layer.

```swift
.target(
    name: "YourApp",
    dependencies: [
        .product(name: "MKLoRaWANMTESwiftSDK", package: "MKLoRaWANMTESwift")
    ]
)
```

Then import the module:

```swift
import MKLoRaWANMTESwiftSDK   // SDK layer only
// import MKLoRaWANMTESwift // SDK layer + built-in UI layer
```

Add the bluetooth usage description to your `Info.plist`:

```xml
<key>NSBluetoothAlwaysUsageDescription</key>
<string>Bluetooth is required to communicate with the device.</string>
```

## Dependencies

| Package | Purpose |
| --- | --- |
| `SnapKit` | Auto layout |
| `MKBaseSwiftModule` | Macros / helpers (font, color, layout, validation) |
| `MKSwiftCustomUI` | Base UI components |
| `MKSwiftBleModule` | BLE base central manager |
| `MKLoRaSwiftCommonModule` | Shared LoRa SDK helpers |
| `IQKeyboardManager` | Keyboard avoiding |

## SDK Usage

### 1. Get the shared instance

```swift
let manager = MKMUSwiftCentralManager.shared
```

### 2. Scan for devices

```swift
manager.delegate = self
manager.startScan()
```

```swift
extension ViewController: MKMUSwiftCentralManagerScanDelegate {

    func mk_mu_receiveDevice(_ deviceModel: [String: Any]) {
        // deviceModel keys are documented in the MKMUSwiftCentralManager+BLE file
    }
}
```

Stop scanning:

```swift
manager.stopScan()
```

### 3. Connect / disconnect

```swift
let peripheral = deviceModel["peripheral"] as? CBPeripheral
MKMUSwiftCentralManager.shared.connectPeripheral(peripheral,
                                        password: "12345678",
                                        sucBlock: { peripheral in
    // connected
}, failedBlock: { error in
    // handle error
})
```

```swift
MKMUSwiftCentralManager.shared.disconnect()
```

### 4. Notifications

* `mk_mu_peripheralConnectStateChangedNotification`
* `mk_mu_centralManagerStateChangedNotification`
* `mk_mu_deviceDisconnectTypeNotification`

### 5. Read and configure data

Interfaces are declared in `MKMUSwiftInterface+Read.swift`, `MKMUSwiftInterface+Config.swift`, `MKMUSwiftInterface.swift`.
All interfaces use the same callback style:

```swift
MKMUSwiftInterface.mu_readDeviceModel(sucBlock: { returnData in
    // handle the result
}, failedBlock: { error in
    // handle error
})
```
