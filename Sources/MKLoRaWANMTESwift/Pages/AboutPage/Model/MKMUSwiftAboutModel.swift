//
//  MKMUSwiftAboutModel.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import UIKit

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

/// About 页面数据模型（对应 OC `MKMUAboutModel`）
public class MKMUSwiftAboutModel: MKLoRaSwiftAboutPageProtocol {

    public var appName = ""

    public var appVersionLabel = ""

    public var firmwareLabel = ""

    public init() {
        appName = "LW008-MTE"
        // 与 OC 一致：App 版本号写死在模型里
        appVersionLabel = "APP Version:1.0.2"
        firmwareLabel = "FW Version:V1.0"
    }

    public var aboutIcon: UIImage? {
        MKMUSwiftResource.icon(name: "mu_aboutIcon")
    }

    public var bottomIcon: UIImage? {
        MKMUSwiftResource.icon(name: "mu_aboutBottomIcon")
    }
}
