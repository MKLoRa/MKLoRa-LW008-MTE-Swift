# LW008-MTE iOS SDK & UI Guide (Swift)

* This package only supports devices based on LW008-MTE.
* It is the Swift version of the Objective-C module `MKLoRaWAN-MTE`, and contains **both the SDK layer and the UI layer**.

## Contents

| Folder | Description |
| --- | --- |
| `Sources/MKLoRaWANMTESwift/SDK` | SDK layer: scanning, connection, data reading and device configuration |
| `Sources/MKLoRaWANMTESwift/Common` | Shared objects: bundle resource, connect model, cloud service injection point, notification names |
| `Sources/MKLoRaWANMTESwift/Pages` | UI layer: scan page, tab bar page, general/device/LoRa settings pages |
| `Sources/MKLoRaWANMTESwift/Assets` | Image resources (`mte_*`) |

## Design instructions

* We divide the communications between SDK and devices into two stages: Scanning stage, Connection stage.
* For ease of understanding, let's take a look at the related classes and the relationships between them.

`MKMUSwiftCentralManager`: global manager, check system's bluetooth status, listen status changes, the most important is scan and connect to devices;

`MKMUSwiftInterface` (Read): when the device is successfully connected, the device data can be read through the interfaces in `MKMUSwiftInterface+Read.swift`;

`MKMUSwiftInterface` (Config): when the device is successfully connected, you can configure the device through the interfaces in `MKMUSwiftInterface+Config.swift`.

## Scanning Stage

In this stage, `MKMUSwiftCentralManager` will scan and analyze the advertisement data of LW008-MTE devices.
Each scanned device is reported as a dictionary, all the keys and the parsing rules are documented in `MKMUSwiftCentralManager+BLE.swift`.

## Connection Stage

The device broadcast information includes whether a password is required when connecting.

1. Enter the password to connect, then call the following method to connect:
   `connectPeripheral(_:password:sucBlock:failedBlock:)`
2. You do not need to enter a password to connect, call the following method to connect:
   `connectPeripheral(_:sucBlock:failedBlock:)`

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

Or add it via Xcode: File -> Add Package Dependencies... and enter the repository URL.

Then import the module:

```swift
import MKLoRaWANMTESwift
```

Add the bluetooth usage description to your `Info.plist`:

```xml
<key>NSBluetoothAlwaysUsageDescription</key>
<string>Bluetooth is required to communicate with the device.</string>
```

## Dependencies

| Package | Purpose |
| --- | --- |
| `MKSwiftBleModule` | BLE base central manager |
| `MKBaseSwiftModule` | Macros / helpers (font, color, layout, validation) |
| `MKSwiftCustomUI` | Base view controller, base table view, cells, alert, picker, HUD |
| `MKLoRaSwiftCommonModule` | Shared LoRa pages (LoRa settings, BLE settings, device info, debugger, OTA, about) |
| `SnapKit` | Auto layout |
| `IQKeyboardManagerSwift` | Keyboard avoiding |

## Start Developing (SDK)

### Get the shared instance of the manager

```swift
let manager = MKMUSwiftCentralManager.shared
```

#### 1. Start scanning task to find devices around you

```swift
manager.delegate = self
manager.startScan()
```

```swift
extension ViewController: MKMUSwiftCentralManagerScanDelegate {

    func mk_mte_receiveDevice(_ deviceModel: [String: Any]) {
        // deviceModel keys are documented in MKMUSwiftCentralManager+BLE.swift
    }
}
```

#### 2. Connect to device

```swift
let peripheral = deviceModel["peripheral"] as? CBPeripheral
MKMUSwiftCentralManager.shared.connectPeripheral(peripheral,
                                            password: "12345678",
                                            sucBlock: { peripheral in
    // connected
}, failedBlock: { error in
    // (error as NSError).userInfo["errorInfo"]
})
```

Disconnect the device:

```swift
MKMUSwiftCentralManager.shared.disconnect()
```

#### 3. Get state

```swift
let status = MKMUSwiftCentralManager.shared.centralStatus()
let connectStatus = MKMUSwiftCentralManager.shared.connectStatus
```

Notifications:

* `mk_mte_centralManagerStateChangedNotification` - the bluetooth status of the phone changes.
* `mk_mte_peripheralConnectStateChangedNotification` - the device connection status changes.
* `mk_mte_deviceDisconnectTypeNotification` - the disconnect reason, read `userInfo["type"]`.

#### 4. Read data from the device

All read interfaces are declared in `MKMUSwiftInterface+Read.swift`, every interface uses the same callback style:

```swift
MKMUSwiftInterface.mu_readDeviceModel(sucBlock: { returnData in
    if let result = returnData as? [String: Any],
       let data = result["result"] as? [String: Any] {
        print(data)
    }
}, failedBlock: { error in
    // handle error
})
```

#### 5. Configure the device

All configuration interfaces are declared in `MKMUSwiftInterface+Config.swift`:

```swift
MKMUSwiftInterface.mu_configDeviceName("LW008-MTE", sucBlock: {
    // success
}, failedBlock: { error in
    // failure
})
```

## Start Developing (UI)

### Entry point

`MKMUSwiftModuleRouter` replaces the Objective-C `CTMediator` target:

```swift
let scanController = MKMUSwiftModuleRouter.scanController(deviceType: 0)
let aboutController = MKMUSwiftModuleRouter.aboutController()
```

Or create it directly:

```swift
let controller = MKMUSwiftScanController()
let navController = MKSwiftBaseNavigationController(rootViewController: controller)
window?.rootViewController = navController
```

### Pages implemented in this package

| Page | Controller |
| --- | --- |
| BatteryConsumptionPage | `MKMUSwiftBatteryConsumptionController` |
| DeviceSettingPage | `MKMUSwiftDeviceSettingController` |
| GeneralPage | `MKMUSwiftGeneralController` |
| IndicatorSettingsPage | `MKMUSwiftIndicatorSettingsController` |
| MessageTypePage | `MKMUSwiftMessageTypeController` |
| OnOffSettingsPage | `MKMUSwiftOnOffSettingsController` |
| PositionPage | `MKMUSwiftPositionController` |
| ScanPage | `MKMUSwiftScanController` |
| SelftestPage | `MKMUSwiftSelftestController` |
| TabBarPage | `MKMUSwiftTabBarController` |

Pages shared with other LoRa products come from `MKLoRaSwiftCommonModule` (for example `MKLoRaSwiftController`,
`MKLoRaSwiftFullSettingController`, `MKLoRaSwiftBleSettingsController`, `MKLoRaSwiftDeviceInfoController`,
`MKLoRaSwiftDebuggerController`, `MKLoRaSwiftUpdateController` and the `MKLoRaSwiftFilterBy*` pages).
Each of them accepts a `pageProtocol` object that is implemented by this package.

### Cloud service (MOKO IoT DM)

The Objective-C module depends on `MKIoTDM_iOS` for login and for creating devices on the cloud.
The Swift package does not bundle that module; instead the capability is injected:

```swift
MKMUSwiftCloudService.shared.service = MyCloudService()
```

When no implementation is injected, the LoRa settings page works in "not logged in" mode.

### Keyboard handling

`MLInputDodger` is replaced by `IQKeyboardManagerSwift`. Pages that contain text fields call
`MKLoRaSwiftKeyboardManager.registerDodgeView(view)` in `viewDidLoad`.

## Migration notes (Objective-C -> Swift)

| Objective-C | Swift |
| --- | --- |
| `MKMUCentralManager` | `MKMUSwiftCentralManager` |
| `MKMUInterface` / `MKMUInterface+MKMUConfig` | `MKMUSwiftInterface` / `MKMUSwiftInterface+Config` |
| `MKMUXxxController` / `Model` / `Cell` | `MKMUSwiftXxxController` / `Model` / `Cell` |
| `protocol` property of a controller | `pageProtocol` |
| `LOADICON(@"MKLoRaWAN-MTE", ..., @"mte_xxxIcon.png")` | `MKMUSwiftResource.icon(name: "mte_xxxIcon")` |
| `CTMediator` target `Target_LoRaWANMTE_Module` | `MKMUSwiftModuleRouter` |
| `MKIoTDM_iOS` | `MKMUSwiftCloudService` injection point |
| `MLInputDodger` | `IQKeyboardManagerSwift` |
| Masonry | SnapKit |

## Changelog

### 1.0.0

* First Swift release, converted from the Objective-C module `MKLoRaWAN-MTE`.
* SDK layer and UI layer are both included, the behavior is aligned with the Objective-C implementation.
