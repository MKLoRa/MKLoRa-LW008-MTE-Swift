//
//  MKMUSwiftValue.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/24.
//

import Foundation

/// 业务侧通用取值工具
internal enum MKMUSwiftValue {

    /// 兼容 Int / NSNumber / String 的整数取值
    /// 注意：MKValid.safeString 只接受 String，SDK 解析返回 Int 时会被转成 ""，不能直接用于数值解析
    static func int(_ value: Any?) -> Int {
        if let number = value as? NSNumber {
            return number.intValue
        }
        if let string = value as? String {
            return Int(string.trimmingCharacters(in: .whitespacesAndNewlines)) ?? 0
        }
        return 0
    }
}
