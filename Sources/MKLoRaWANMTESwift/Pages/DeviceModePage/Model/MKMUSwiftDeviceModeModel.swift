//
//  MKMUSwiftDeviceModeModel.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import UIKit

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

/// Device Mode 页数据模型（对应 OC `MKMUDeviceModeController` 的读取/写入逻辑）
public class MKMUSwiftDeviceModeModel: NSObject, MKLoRaSwiftDeviceModePageProtocol {

    /// 0:Standby 1:Periodic 2:Timing 3:Motion 4:Time-Segmented
    public var mode: Int = 2

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - MKLoRaSwiftDeviceModePageProtocol

    public func deviceModeDataList() -> [String] {
        ["Standby Mode", "Periodic Mode", "Timing Mode", "Motion Mode", "Time-Segmented Mode"]
    }

    public func deviceModeSubPageTitles() -> [String]? {
        ["Standby Mode", "Timing Mode", "Periodic Mode", "Motion Mode", "Time-Segmented Mode"]
    }

    public func deviceModeSubPageViewControllers() -> [UIViewController]? {
        let standby = MKLoRaSwiftStandbyModeController()
        standby.pageProtocol = MKMUSwiftStandbyModeModel()

        let timing = MKLoRaSwiftTimingModeController()
        timing.pageProtocol = MKMUSwiftTimingModeModel()

        let periodic = MKLoRaSwiftPeriodicModeController()
        periodic.pageProtocol = MKMUSwiftPeriodicModeModel()

        let motion = MKLoRaSwiftMotionModeController()
        motion.pageProtocol = MKMUSwiftMotionModeModel()

        let timeSegmented = MKLoRaSwiftTimeSegmentedController()
        timeSegmented.pageProtocol = MKMUSwiftTimeSegmentedModel()

        return [standby, timing, periodic, motion, timeSegmented]
    }

    // MARK: - MKLoRaSwiftDeviceModePageBaseProtocol

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        DispatchQueue.global().async {
            var success = false
            MKMUSwiftInterface.mu_readWorkMode(sucBlock: { returnData in
                success = true
                let result = (returnData as? [String: Any])?["result"] as? [String: Any]
                self.mode = MKMUSwiftValue.int(result?["mode"])
                self.semaphore.signal()
            }, failedBlock: { _ in
                self.semaphore.signal()
            })

            _ = self.semaphore.wait(timeout: .distantFuture)
            DispatchQueue.main.async {
                if success {
                    sucBlock()
                    return
                }
                let error = NSError(domain: "DeviceMode",
                                    code: -999,
                                    userInfo: ["errorInfo": "Read Device Mode Error"])
                failedBlock(error)
            }
        }
    }

    public func configData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        DispatchQueue.global().async {
            var success = false
            MKMUSwiftInterface.mu_configWorkMode(MKMUSwiftDeviceMode(rawValue: self.mode) ?? .standbyMode,
                                                 sucBlock: {
                success = true
                self.semaphore.signal()
            }, failedBlock: { _ in
                self.semaphore.signal()
            })

            _ = self.semaphore.wait(timeout: .distantFuture)
            DispatchQueue.main.async {
                if success {
                    sucBlock()
                    return
                }
                let error = NSError(domain: "DeviceMode",
                                    code: -999,
                                    userInfo: ["errorInfo": "Config Device Mode Error"])
                failedBlock(error)
            }
        }
    }
}
