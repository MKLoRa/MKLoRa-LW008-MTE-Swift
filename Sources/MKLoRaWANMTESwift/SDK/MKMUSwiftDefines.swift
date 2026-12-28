//
//  MKMUSwiftDefines.swift
//  MKLoRaWANMTESwiftSDK
//
//  Created by aa on 2026/12/23.
//

import Foundation

// MARK: - 通知名

public extension Notification.Name {

    /// 设备连接状态变化通知
    static let mk_mu_peripheralConnectStateChangedNotification =
        Notification.Name("mk_mu_peripheralConnectStateChangedNotification")

    /// 蓝牙中心状态变化通知
    static let mk_mu_centralManagerStateChangedNotification =
        Notification.Name("mk_mu_centralManagerStateChangedNotification")

    /// 设备断开连接的类型通知
    ///
    /// After connecting the device, if no password is entered within one minute, it returns 0x01.
    /// After successful password change, it returns 0x02, the device has no data communication
    /// for three consecutive minutes, it returns 0x03, and the shutdown protocol is sent to make
    /// the device shut down and return 0x04. Reset the device, return 0x05.
    static let mk_mu_deviceDisconnectTypeNotification =
        Notification.Name("mk_mu_deviceDisconnectTypeNotification")
}

// MARK: - 枚举

/// 设备连接状态（对应 OC `mk_mu_centralConnectStatus`）
public enum MKMUSwiftCentralConnectStatus: Int, Sendable {
    /// 未知状态
    case unknow = 0
    /// 正在连接
    case connecting
    /// 连接成功
    case connected
    /// 连接失败
    case connectedFailed
    case disconnect
}

/// 蓝牙中心状态（对应 OC `mk_mu_centralManagerStatus`）
public enum MKMUSwiftCentralManagerStatus: Int, Sendable {
    /// 不可用
    case unable = 0
    /// 可用状态
    case enable
}

/// 扫描设备类型（对应 OC `mk_mu_scanDeviceType`）
public enum MKMUSwiftScanDeviceType: Int, Sendable {
    /// 008-MTE
    case mte = 0
    /// 008-PTE
    case pte
    /// 001-BGE
    case bge
    /// 011-MT
    case mt
}

/// 磁铁开机方式选择（对应 OC `mk_mu_magnetTurnOnMethod`）
public enum MKMUSwiftMagnetTurnOnMethod: Int, Sendable {
    /// Multiple approaches
    case multipleApproaches = 0
    /// Continuous approach
    case continuousApproach
}

/// 设备工作模式（对应 OC `mk_mu_deviceMode`）
public enum MKMUSwiftDeviceMode: Int, Sendable {
    /// Standby mode
    case standbyMode = 0
    /// Periodic mode
    case periodicMode
    /// Timing mode
    case timingMode
    /// Motion Mode
    case motionMode
    /// Time-Segmented Mode
    case timeSegmentedMode
}

/// 低电百分比（对应 OC `mk_mu_lowPowerPrompt`）
public enum MKMUSwiftLowPowerPrompt: Int, Sendable {
    case tenPercent = 0
    case twentyPercent
    case thirtyPercent
    case fortyPercent
    case fiftyPercent
    case sixtyPercent
}

/// 定位策略（对应 OC `mk_mu_positioningStrategy`）
public enum MKMUSwiftPositioningStrategy: Int, Sendable {
    /// BLE
    case ble = 0
    /// GPS
    case gps
    /// BLE + GPS
    case bleAndGps_1
    /// BLE * GPS
    case bleAndGps_2
    /// BLE & GPS
    case bleAndGps_3
}

/// 过滤条件之间的关系（对应 OC `mk_mu_filterRelationship`）
public enum MKMUSwiftFilterRelationship: Int, Sendable {
    case null = 0
    case mac
    case advName
    case rawData
    case advNameAndRawData
    case macAndadvNameAndRawData
    case advNameOrRawData
}

/// 按 TLM 版本过滤（对应 OC `mk_mu_filterByTLMVersion`）
public enum MKMUSwiftFilterByTLMVersion: Int, Sendable {
    /// Do not filter data.
    case null = 0
    /// Unencrypted TLM data.
    case version0
    /// Encrypted TLM data.
    case version1
}

/// 按其他条件过滤（对应 OC `mk_mu_filterByOther`）
public enum MKMUSwiftFilterByOther: Int, Sendable {
    /// Filter by A condition.
    case a = 0
    /// Filter by A & B condition.
    case ab
    /// Filter by A | B condition.
    case aOrB
    /// Filter by A & B & C condition.
    case abc
    /// Filter by (A & B) | C condition.
    case abOrC
    /// Filter by A | B | C condition.
    case aOrBOrC
}

/// 数据格式（对应 OC `mk_mu_dataFormat`）
public enum MKMUSwiftDataFormat: Int, Sendable {
    case das = 0
    case customer
}

/// 定位系统（对应 OC `mk_mu_positioningSystem`）
public enum MKMUSwiftPositioningSystem: Int, Sendable {
    case gps = 0
    case beidou
    case gpsAndBeidou
}

/// LoRaWAN 频段（对应 OC `mk_mu_loraWanRegion`）
public enum MKMUSwiftLoRaWANRegion: Int, Sendable {
    case as923 = 0
    case au915
    case eu868
    case kr920
    case in865
    case us915
    case ru864
    case as923_1
    case as923_2
    case as923_3
    case as923_4
}

/// LoRaWAN 入网方式（对应 OC `mk_mu_loraWanModem`）
public enum MKMUSwiftLoRaWANModem: Int, Sendable {
    case abp = 0
    case otaa
}

/// LoRaWAN 消息类型（对应 OC `mk_mu_loraWanMessageType`）
public enum MKMUSwiftLoRaWANMessageType: Int, Sendable {
    /// Non-acknowledgement frame.
    case unconfirmMessage = 0
    /// Confirm the frame.
    case confirmMessage
}

/// 蓝牙发射功率（对应 OC `mk_mu_txPower`）
public enum MKMUSwiftTxPower: Int, Sendable {
    /// RadioTxPower:-40dBm
    case neg40dBm = 0
    /// -20dBm
    case neg20dBm
    /// -16dBm
    case neg16dBm
    /// -12dBm
    case neg12dBm
    /// -8dBm
    case neg8dBm
    /// -4dBm
    case neg4dBm
    /// 0dBm
    case zero0dBm
    /// 3dBm
    case three3dBm
    /// 4dBm
    case four4dBm
}

/// 蓝牙定位机制（对应 OC `mk_mu_bluetoothFixMechanism`）
public enum MKMUSwiftBluetoothFixMechanism: Int, Sendable {
    case timePriority = 0
    case rssiPriority
}

/// 运动检测状态（对应 OC `mk_mu_detectionStatus`）
public enum MKMUSwiftDetectionStatus: Int, Sendable {
    case noMotionDetected = 0
    case motionDetected
    case all
}

/// 传感器灵敏度（对应 OC `mk_mu_sensorSensitivity`）
public enum MKMUSwiftSensorSensitivity: Int, Sendable {
    case low = 0
    case medium
    case high
    case all
}

/// 门磁状态（对应 OC `mk_mu_doorStatus`）
public enum MKMUSwiftDoorStatus: Int, Sendable {
    case close = 0
    case open
    case all
}

/// 延迟响应状态（对应 OC `mk_mu_delayResponseStatus`）
public enum MKMUSwiftDelayResponseStatus: Int, Sendable {
    case low = 0
    case medium
    case high
    case all
}

// MARK: - 协议

/// 指示灯开关状态（对应 OC `mk_mu_indicatorSettingsProtocol`）
public protocol MKMUSwiftIndicatorSettingsProtocol: AnyObject {
    var lowPower: Bool { get set }
    var broadcast: Bool { get set }
    var networkCheck: Bool { get set }
    var inFix: Bool { get set }
    var fixSuccessful: Bool { get set }
    var failToFix: Bool { get set }
}

/// 定时模式上报时间点（对应 OC `mk_mu_timingModeReportingTimePointProtocol`）
public protocol MKMUSwiftTimingModeReportingTimePointProtocol: AnyObject {
    /// 0~23
    var hour: Int { get set }
    /// 0-59
    var minuteGear: Int { get set }
}

/// 时间段模式的时间段设置（对应 OC `mk_mu_timeSegmentedModeTimePeriodSettingProtocol`）
public protocol MKMUSwiftTimeSegmentedModeTimePeriodSettingProtocol: AnyObject {
    /// 0~24
    var startHour: Int { get set }
    /// 0-59
    var startMinuteGear: Int { get set }
    /// 0~24
    var endHour: Int { get set }
    /// 0-59
    var endMinuteGear: Int { get set }
    /// Report Interval   30s - 86400s
    var interval: Int { get set }
}

/// BLE 过滤原始数据（对应 OC `mk_mu_BLEFilterRawDataProtocol`）
public protocol MKMUSwiftBLEFilterRawDataProtocol: AnyObject {
    /// The currently filtered data type, refer to the definition of different Bluetooth data types by the
    /// International Bluetooth Organization, 1 byte of hexadecimal data
    var dataType: String { get set }
    /// Data location to start filtering.
    var minIndex: Int { get set }
    /// Data location to end filtering.
    var maxIndex: Int { get set }
    /// The currently filtered content. If minIndex==0,maxIndex must be 0.The data length should be
    /// maxIndex-minIndex, if maxIndex=0&&minIndex==0, the item length is not checked whether it meets the
    /// requirements.MAX length:29 Bytes
    var rawData: String { get set }
}

// MARK: - Delegate

/// 扫描代理（对应 OC `mk_mu_centralManagerScanDelegate`）
public protocol MKMUSwiftCentralManagerScanDelegate: AnyObject {

    /// 扫描到新设备
    ///
    /// ```
    /// [
    ///   "rssi": -55,
    ///   "peripheral": CBPeripheral,
    ///   "deviceName": "LW008-MTE",
    ///   "txPower": -55,            // dBm
    ///   "deviceType": "00",        // "00": MTE "10": PTE "20": BGE "30": MT
    ///   "voltage": "3.333",        // V
    ///   "chargeStatus": false,
    ///   "lowPower": false,
    ///   "needPassword": true,
    ///   "idle": false,
    ///   "workMode": "0",
    ///   "macAddress": "AA:BB:CC:DD:EE:FF",
    ///   "connectable": true
    /// ]
    /// ```
    func mk_mu_receiveDevice(_ deviceModel: [String: Any])
}

public extension MKMUSwiftCentralManagerScanDelegate {

    /// 开始扫描
    func mk_mu_startScan() {}

    /// 停止扫描
    func mk_mu_stopScan() {}
}

/// 设备存储数据代理（对应 OC `mk_mu_storageDataDelegate`）
public protocol MKMUSwiftStorageDataDelegate: AnyObject {
    func mk_mu_receiveStorageData(_ content: String)
}

/// 日志代理（对应 OC `mk_mu_centralManagerLogDelegate`）
public protocol MKMUSwiftCentralManagerLogDelegate: AnyObject {
    func mk_mu_receiveLog(_ deviceLog: String)
}

// MARK: - 错误构造

public enum MKMUSwiftError {

    /// 中心管理器错误（domain: com.moko.MPCentralManager）
    public static func centralManager(_ message: String) -> NSError {
        NSError(domain: "com.moko.MPCentralManager",
                code: -999,
                userInfo: ["errorInfo": message])
    }

    /// 通信任务错误（domain: com.moko.operationError）
    public static func operation(_ message: String) -> NSError {
        NSError(domain: "com.moko.operationError",
                code: -999,
                userInfo: ["errorInfo": message])
    }
}
