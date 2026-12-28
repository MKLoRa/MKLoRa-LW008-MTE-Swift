//
//  MKMUSwiftCreateLoRaDeviceModel.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import Foundation

import MKBaseSwiftModule

/// 云端创建设备参数模型（对应 OC `MKMUCreateLoRaDeviceModel`）
public class MKMUSwiftCreateLoRaDeviceModel: NSObject {

    public var macAddress = ""

    /// 是否是正式环境
    public var isHome = false

    /// 网关ID，空或者八个字节
    public var gwId = ""

    /// 0:AS923 1:EU868 2:US915-0 3:US915-1 4:AU915-0 5:AU915-1
    public var region = 0

    /// 登录用户名
    public var username = ""

    public func params() -> [String: Any] {
        let valid = valid()
        if MKValid.isStringValid(valid) {
            return ["error": valid]
        }
        let devEui = "\(macAddress.prefix(6))ffff\(macAddress.suffix(6))"
        let applicationIdFull = applicationIdFullValue()
        let devName = "\(applicationIdFull)_\(String(devEui.suffix(4)).uppercased())"
        let gwId = self.gwId.lowercased()
        var gwName = ""
        if MKValid.isStringValid(self.gwId) {
            gwName = "\(username)_\(String(gwId.suffix(4)).uppercased())"
        }
        let joinEui = "70b3d57ed0026b87"
        let nwkKey = "2b7e151628aed2a6abf7\(macAddress)"
        var regionString = "AS923"
        if region == 1 {
            regionString = "EU868"
        } else if region == 2 {
            regionString = "US915_0"
        } else if region == 3 {
            regionString = "US915_1"
        } else if region == 4 {
            regionString = "AU915_0"
        } else if region == 5 {
            regionString = "AU915_1"
        }
        let devProfilesSearch = "\(regionString)_\(profilesType())"

        return [
            "devEui": devEui,
            "model": model(),
            "applicationIdFull": applicationIdFull,
            "devName": devName,
            "devDesc": username,
            "gwId": gwId,
            "gwName": gwName,
            "gwSearch": gwName,
            "gwDesc": gwName,
            "joinEui": joinEui,
            "nwkKey": nwkKey,
            "devProfilesSearch": devProfilesSearch
        ]
    }

    // MARK: - Private method

    private func valid() -> String {
        macAddress = macAddress.replacingOccurrences(of: ":", with: "")
        if !macAddress.matchesRegex(String.isHexadecimal) || macAddress.count != 12 {
            return "Mac error"
        }
        macAddress = macAddress.lowercased()
        if MKValid.isStringValid(gwId) && !gwId.matchesRegex(String.isHexadecimal) && gwId.count != 16 {
            return "gwId error"
        }
        if region < 0 || region > 5 {
            return "Region error"
        }
        if !MKValid.isStringValid(username) {
            return "Username cannot be empty"
        }
        return ""
    }

    private func model() -> String {
        if MKMUSwiftConnectModel.shared.deviceType == "00" {
            //"00":LW008-MTE
            return "61"
        }
        if MKMUSwiftConnectModel.shared.deviceType == "10" {
            //"10":LW008-PTE
            return "62"
        }
        if MKMUSwiftConnectModel.shared.deviceType == "20" {
            //"20":LW001-BGE
            return "21"
        }
        if MKMUSwiftConnectModel.shared.deviceType == "30" {
            //"30":LW011-MT
            return "115"
        }
        return "61"
    }

    private func applicationIdFullValue() -> String {
        if MKMUSwiftConnectModel.shared.deviceType == "00" {
            //"00":LW008-MTE
            return "LW008_MTE"
        }
        if MKMUSwiftConnectModel.shared.deviceType == "10" {
            //"10":LW008-PTE
            return "LW008_PTE"
        }
        if MKMUSwiftConnectModel.shared.deviceType == "20" {
            //"20":LW001-BGE
            return "LW001_BGE"
        }
        if MKMUSwiftConnectModel.shared.deviceType == "30" {
            //"30":LW011-MT
            return "LW011_MT"
        }
        return "LW008_MTE"
    }

    private func profilesType() -> String {
        "008_MTE"
    }
}
