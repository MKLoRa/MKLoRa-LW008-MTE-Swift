//
//  MKMUSwiftCentralManager+BLE.swift
//  MKLoRaWANMTESwiftSDK
//
//  Created by aa on 2026/12/23.
//

import Foundation
@preconcurrency import CoreBluetooth

import MKSwiftBleModule

// MARK: - MKSwiftBleScanProtocol
extension MKMUSwiftCentralManager {

    public func centralManagerDiscoverPeripheral(_ peripheral: CBPeripheral,
                                                 advertisementData: MKBleAdvInfo) {
        let dataModel = parseModel(with: advertisementData, peripheral: peripheral)
        guard !dataModel.isEmpty else {
            return
        }
        if Thread.isMainThread {
            delegate?.mk_mu_receiveDevice(dataModel)
        } else {
            DispatchQueue.main.async { [weak self] in
                self?.delegate?.mk_mu_receiveDevice(dataModel)
            }
        }
    }

    public func centralManagerStartScan() {
        logToLocal("开始扫描")
        delegate?.mk_mu_startScan()
    }

    public func centralManagerStopScan() {
        logToLocal("停止扫描")
        delegate?.mk_mu_stopScan()
    }

    private func parseModel(with advertisementData: MKBleAdvInfo,
                            peripheral: CBPeripheral) -> [String: Any] {
        if advertisementData.rssi.intValue == 127 {
            return [:]
        }
        guard let manufacturerData = advertisementData.serviceData?[CBUUID(string: "AA12")] else {
            return [:]
        }
        if manufacturerData.count != 14 {
            return [:]
        }
        let content = MKSwiftBleSDKAdopter.hexStringFromData(manufacturerData)
        let hex = content as NSString

        let deviceType = hex.substring(with: NSRange(location: 0, length: 2))

        if scanDeviceType == .mte && deviceType != "00" {
            // LW008-MTE的广播类型是00
            return [:]
        } else if scanDeviceType == .pte && deviceType != "10" {
            // LW008-PTE的广播类型是10
            return [:]
        } else if scanDeviceType == .bge && deviceType != "20" {
            // LW001-BGE的广播类型是20
            return [:]
        } else if scanDeviceType == .mt && deviceType != "30" {
            // LW011-MT的广播类型是30
            return [:]
        }

        let tempMac = hex.substring(with: NSRange(location: 2, length: 12)).uppercased() as NSString
        let macAddress = String(format: "%@:%@:%@:%@:%@:%@",
                                tempMac.substring(with: NSRange(location: 0, length: 2)),
                                tempMac.substring(with: NSRange(location: 2, length: 2)),
                                tempMac.substring(with: NSRange(location: 4, length: 2)),
                                tempMac.substring(with: NSRange(location: 6, length: 2)),
                                tempMac.substring(with: NSRange(location: 8, length: 2)),
                                tempMac.substring(with: NSRange(location: 10, length: 2)))

        let voltage = MKSwiftBleSDKAdopter.getDecimalStringWithHex(content,
                                                                   range: NSRange(location: 14, length: 4))
        let lowPower = (hex.substring(with: NSRange(location: 18, length: 2)) == "01")
        let chargeStatus = (hex.substring(with: NSRange(location: 20, length: 2)) == "01")
        let needPassword = (hex.substring(with: NSRange(location: 22, length: 2)) == "01")
        let idle = (hex.substring(with: NSRange(location: 24, length: 2)) == "01")
        let workMode = MKSwiftBleSDKAdopter.getDecimalStringWithHex(content,
                                                                    range: NSRange(location: 26, length: 2))

        logToLocal("扫描到设备:" + content)

        var model: [String: Any] = [
            "rssi": advertisementData.rssi,
            "peripheral": peripheral,
            "deviceName": advertisementData.localName ?? "",
            "deviceType": deviceType,
            "voltage": voltage,
            "chargeStatus": chargeStatus,
            "lowPower": lowPower,
            "needPassword": needPassword,
            "idle": idle,
            "workMode": workMode,
            "macAddress": macAddress,
        ]
        if let txPower = advertisementData.txPowerLevel {
            model["txPower"] = txPower
        } else {
            model["txPower"] = ""
        }
        if let connectable = advertisementData.isConnectable {
            model["connectable"] = connectable
        }
        return model
    }
}

// MARK: - MKSwiftBleCentralManagerStateProtocol
extension MKMUSwiftCentralManager {

    public func centralManagerStateChanged(_ state: MKSwiftCentralManagerState) {
        logToLocal("蓝牙中心改变:\(state == .enable ? 1 : 0)")
        NotificationCenter.default.post(name: .mk_mu_centralManagerStateChangedNotification, object: nil)
    }

    public func peripheralConnectStateChanged(_ state: MKSwiftPeripheralConnectState) {
        // 连接成功的判断必须是发送密码成功之后
        switch state {
        case .unknown:
            connectStatus = .unknow
        case .connecting:
            connectStatus = .connecting
        case .connectedFailed:
            connectStatus = .connectedFailed
        case .disconnect:
            connectStatus = .disconnect
        case .connected:
            break
        }
        logToLocal("连接状态发生改变:\(connectStatus.rawValue)")
        NotificationCenter.default.post(name: .mk_mu_peripheralConnectStateChangedNotification, object: nil)
    }
}

// MARK: - 数据收发回调
extension MKMUSwiftCentralManager {

    public func peripheral(_ peripheral: CBPeripheral,
                           didUpdateValueFor characteristic: CBCharacteristic,
                           error: Error?) {
        if error != nil {
            logToLocal("+++++++++++++++++接收数据出错")
            return
        }
        guard let value = characteristic.value else { return }
        if characteristic.uuid != CBUUID(string: "AA05") {
            // 非日志
            saveToLogData(MKSwiftBleSDKAdopter.hexStringFromData(value), appToDevice: false)
        }
        if characteristic.uuid == CBUUID(string: "AA01") {
            // 引起设备断开连接的类型
            let content = MKSwiftBleSDKAdopter.hexStringFromData(value) as NSString
            guard content.length >= 12 else { return }
            NotificationCenter.default.post(name: .mk_mu_deviceDisconnectTypeNotification,
                                            object: nil,
                                            userInfo: ["type": content.substring(with: NSRange(location: 10, length: 2))])
            return
        }
        if characteristic.uuid == CBUUID(string: "AA05") {
            // 设备存储的数据
            let content = MKSwiftBleSDKAdopter.hexStringFromData(value)
            guard !content.isEmpty else { return }
            dataDelegate?.mk_mu_receiveStorageData(content)
            return
        }
        if characteristic.uuid == CBUUID(string: "AA04") {
            // 日志
            guard let content = String(data: value, encoding: .utf8), !content.isEmpty else { return }
            saveToLogData(content, appToDevice: false)
            logDelegate?.mk_mu_receiveLog(content)
            return
        }
    }

    public func peripheral(_ peripheral: CBPeripheral,
                           didWriteValueFor characteristic: CBCharacteristic,
                           error: Error?) {
        if error != nil {
            logToLocal("发送数据出错")
        }
    }
}
