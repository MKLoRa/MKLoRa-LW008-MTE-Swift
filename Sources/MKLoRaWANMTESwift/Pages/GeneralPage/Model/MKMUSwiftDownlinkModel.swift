//
//  MKMUSwiftDownlinkModel.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import Foundation

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

public class MKMUSwiftDownlinkModel: NSObject, MKLoRaSwiftDownlinkPageProtocol {

    /// Positioning Strategy
    public var positioningStrategy: Int = 0

    // MARK: - MKLoRaSwiftDownlinkPageProtocol

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        MKMUSwiftInterface.mu_readDownlinkPositioningStrategy(sucBlock: { returnData in
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            // SDK 解析出的 strategy 是十进制字符串，OC 用 integerValue 取整，这里两种类型都兼容
            self.positioningStrategy = MKMUSwiftValue.int(result?["strategy"])
            sucBlock()
        }, failedBlock: { error in
            failedBlock(error as NSError)
        })
    }

    public func configData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        MKMUSwiftInterface.mu_configDownlinkPositioningStrategy(MKMUSwiftPositioningStrategy(rawValue: positioningStrategy) ?? .ble,
                                                               sucBlock: {
                                                                   sucBlock()
                                                               }, failedBlock: { error in
                                                                   failedBlock(error as NSError)
                                                               })
    }
}
