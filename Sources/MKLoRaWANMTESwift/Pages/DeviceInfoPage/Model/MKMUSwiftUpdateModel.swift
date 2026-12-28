//
//  MKMUSwiftUpdateModel.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import Foundation
import CoreBluetooth

import MKLoRaSwiftCommonModule

public class MKMUSwiftUpdateModel: NSObject, MKLoRaSwiftUpdatePageProtocol {

    // MARK: - MKLoRaSwiftUpdatePageProtocol

    public func mk_lora_update_useDFUWapper() -> Bool {
        false
    }

    public func mk_lora_update_peripheral() -> CBPeripheral? {
        MKMUSwiftCentralManager.shared.peripheral()
    }

    public func mk_lora_update_startDfuNotificationName() -> String? {
        "mk_mu_startDfuProcessNotification"
    }

    public func mk_lora_update_centralManagerDealloc() {
        MKMUSwiftCentralManager.sharedDealloc()
    }

    public func mk_lora_update_cleanUpAfterUpdate() {
        MKMUSwiftCentralManager.sharedDealloc()
        NotificationCenter.default.post(name: .mk_mu_centralDeallocNotification, object: nil)
    }
}
