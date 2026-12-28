//
//  MKMUSwiftOnOffSettingsModel.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import Foundation

import MKBaseSwiftModule

/// ON/OFF Settings 页数据模型（对应 OC `MKMUOnOffSettingsModel`）
public class MKMUSwiftOnOffSettingsModel: NSObject {

    /// 磁铁开机方式选择，0:Multiple approaches 1:Continuous approach
    public var onOffMethod: Int = 0

    /// Shut-Down Payload
    public var shutDownPayload: Bool = false

    /// OFF by Magnetic
    public var offByButton: Bool = false

    /// Auto Power On（仅 LW011-MT 支持）
    public var autoPowerOn: Bool = false

    private let readQueue = DispatchQueue(label: "OnOffSettingsQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.readOnOffMethod() {
                self.operationFailedBlock(with: "Read ON/Off Method Error", block: failedBlock)
                return
            }

            if !self.readShutDownPayload() {
                self.operationFailedBlock(with: "Read Shut-Down Payload Error", block: failedBlock)
                return
            }

            if !self.readOffByButton() {
                self.operationFailedBlock(with: "Read Off By Button Error", block: failedBlock)
                return
            }

            if MKMUSwiftConnectModel.shared.deviceType == "30" {
                //LW011-MT
                if !self.readAutoPowerOn() {
                    self.operationFailedBlock(with: "Read Auto Power On Error", block: failedBlock)
                    return
                }
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - Interface

    private func readOnOffMethod() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readMagnetTurnOnMethod(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.onOffMethod = MKMUSwiftValue.int(result?["method"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readShutDownPayload() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readShutdownPayloadStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.shutDownPayload = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readOffByButton() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readHallPowerOffStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.offByButton = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readAutoPowerOn() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readAutoPowerOnAfterCharging(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.autoPowerOn = result?["isOn"] as? Bool ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    // MARK: - Private method

    private func operationFailedBlock(with msg: String, block: @escaping (NSError) -> Void) {
        DispatchQueue.main.async {
            let error = NSError(domain: "OnOffSettingsParams",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }
}
