//
//  MKMUSwiftTimeSegmentedModel.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/21.
//

import UIKit

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

/// 时间段模式的时间段模型（对应 OC `MKMUTimeSegmentedTimePeriodModel`）
public typealias MKMUSwiftTimeSegmentedTimePeriodModel = MKLoRaSwiftTimeSegmentedTimePeriodModel

extension MKLoRaSwiftTimeSegmentedTimePeriodModel: MKMUSwiftTimeSegmentedModeTimePeriodSettingProtocol {}

/// Time-Segmented Mode 页数据模型（对应 OC `MKMUTimeSegmentedModel`）
public class MKMUSwiftTimeSegmentedModel: NSObject, MKLoRaSwiftTimeSegmentedPageProtocol {

    /// 0:BLE  1:GPS  2:BLE+GPS  3:BLE*GPS  4:BLE&GPS
    public var strategy: Int = 0

    public var pointList: [MKLoRaSwiftTimeSegmentedTimePeriodModel] = []

    public var maxPointList: Int = 3

    private let readQueue = DispatchQueue(label: "TimeSegmentedModeQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.readStrategy() {
                self.operationFailedBlock(with: "Read Positioning Strategy Error", block: failedBlock)
                return
            }

            if !self.readReportingTimePoint() {
                self.operationFailedBlock(with: "Read Reporting Time Point Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    public func configData(pointList: [MKLoRaSwiftTimeSegmentedTimePeriodModel],
                           sucBlock: @escaping () -> Void,
                           failedBlock: @escaping (NSError) -> Void) {
        var configList: [MKLoRaSwiftTimeSegmentedTimePeriodModel] = []
        for point in pointList {
            let model = MKMUSwiftTimeSegmentedTimePeriodModel()
            model.startHour = point.startHour
            model.startMinuteGear = point.startMinuteGear
            model.endHour = point.endHour
            model.endMinuteGear = point.endMinuteGear
            model.interval = point.interval
            configList.append(model)
        }

        readQueue.async {
            if !self.configStrategy() {
                self.operationFailedBlock(with: "Config Positioning Strategy Error", block: failedBlock)
                return
            }

            if !self.configReportingTimePoint(configList) {
                self.operationFailedBlock(with: "Config Reporting Time Point Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - Private method

    private func readStrategy() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readTimeSegmentedModeStrategy(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.strategy = MKMUSwiftValue.int(result?["strategy"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configStrategy() -> Bool {
        var success = false
        let strategy = MKMUSwiftPositioningStrategy(rawValue: self.strategy) ?? .ble
        MKMUSwiftInterface.mu_configTimeSegmentedModeStrategy(strategy, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readReportingTimePoint() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readTimeSegmentedModeTimePeriodSetting(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            let pointList = result?["timeList"] as? [[String: Any]] ?? []
            var tempList: [MKLoRaSwiftTimeSegmentedTimePeriodModel] = []
            for params in pointList {
                let pointModel = MKLoRaSwiftTimeSegmentedTimePeriodModel()
                // SDK 解析结果里是 Int，不能走 safeString（非 String 会返回 ""，导致全部变成 0）
                pointModel.startHour = MKMUSwiftValue.int(params["startHour"])
                pointModel.startMinuteGear = MKMUSwiftValue.int(params["startMinuteGear"])
                pointModel.endHour = MKMUSwiftValue.int(params["endHour"])
                pointModel.endMinuteGear = MKMUSwiftValue.int(params["endMinuteGear"])
                pointModel.interval = MKMUSwiftValue.int(params["reportInterval"])
                tempList.append(pointModel)
            }
            self.pointList = tempList
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configReportingTimePoint(_ pointList: [MKLoRaSwiftTimeSegmentedTimePeriodModel]) -> Bool {
        var localList: [MKMUSwiftTimeSegmentedModeTimePeriodSettingProtocol] = []
        for point in pointList {
            let localPoint = MKMUSwiftTimeSegmentedTimePeriodModel()
            localPoint.startHour = point.startHour
            localPoint.startMinuteGear = point.startMinuteGear
            localPoint.endHour = point.endHour
            localPoint.endMinuteGear = point.endMinuteGear
            localPoint.interval = point.interval
            localList.append(localPoint)
        }
        var success = false
        MKMUSwiftInterface.mu_configTimeSegmentedModeTimePeriodSetting(localList, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func operationFailedBlock(with msg: String, block: @escaping (NSError) -> Void) {
        DispatchQueue.main.async {
            let error = NSError(domain: "timingModeParams",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }
}
