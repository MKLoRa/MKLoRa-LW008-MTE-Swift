//
//  MKMUSwiftSelftestModel.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import Foundation

import MKBaseSwiftModule

/// Selftest 页数据模型（对应 OC `MKMUSelftestModel`）
public class MKMUSwiftSelftestModel: NSObject {

    /// PCBA Status
    public var pcbaStatus: String = ""

    /// GPS 自检结果（二进制第 7 位）
    public var gps: String = ""

    /// 加速度自检结果（二进制第 6 位）
    public var acceData: String = ""

    /// Flash 自检结果（二进制第 5 位）
    public var flash: String = ""

    private let readQueue = DispatchQueue(label: "selftestQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    // MARK: - interface

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.readPCBAStatus() {
                self.operationFailedBlock(with: "Read PCBA Status Error", block: failedBlock)
                return
            }
            if !self.readSelftestStatus() {
                self.operationFailedBlock(with: "Read Self Test Status Error", block: failedBlock)
                return
            }

            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - Interface

    private func readPCBAStatus() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readPCBAStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.pcbaStatus = MKValid.safeString(result?["status"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readSelftestStatus() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readSelftestStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            let binary = self.binaryByhex(MKValid.safeString(result?["status"]))
            if binary.count >= 8 {
                self.gps = String(binary[binary.index(binary.startIndex, offsetBy: 7)])
                self.acceData = String(binary[binary.index(binary.startIndex, offsetBy: 6)])
                self.flash = String(binary[binary.index(binary.startIndex, offsetBy: 5)])
            } else {
                self.gps = ""
                self.acceData = ""
                self.flash = ""
            }
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })

        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    // MARK: - Private method

    private func binaryByhex(_ hex: String) -> String {
        let hexDic: [Character: String] = [
            "0": "0000", "1": "0001", "2": "0010",
            "3": "0011", "4": "0100", "5": "0101",
            "6": "0110", "7": "0111", "8": "1000",
            "9": "1001", "A": "1010", "a": "1010",
            "B": "1011", "b": "1011", "C": "1100",
            "c": "1100", "D": "1101", "d": "1101",
            "E": "1110", "e": "1110", "F": "1111",
            "f": "1111"
        ]
        var binaryString = ""
        for character in hex {
            binaryString += hexDic[character] ?? ""
        }
        return binaryString
    }

    private func operationFailedBlock(with msg: String, block: @escaping (NSError) -> Void) {
        DispatchQueue.main.async {
            let error = NSError(domain: "selftest",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }
}
