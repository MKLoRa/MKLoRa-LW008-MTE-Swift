//
//  MKMUSwiftModuleRouter.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import UIKit

import MKLoRaSwiftCommonModule

/// 模块页面路由（替代 OC CTMediator 的 `Target_LoRaWANMU_Module`）
///
/// OC 通过 `Action_LoRaWANMU_Module_ScanController:` / `Action_LoRaWANMU_Module_AboutController:`
/// 对外提供页面，Swift 直接用静态方法返回控制器，宿主自行决定 push 还是 present。
@MainActor
public enum MKMUSwiftModuleRouter {

    /// 扫描页面
    public static func scanController(deviceType: Int = 0) -> UIViewController {
        let vc = MKMUSwiftScanController()
        vc.deviceType = deviceType
        return vc
    }

    /// 关于页面
    public static func aboutController() -> UIViewController {
        let vc = MKLoRaSwiftAboutController()
        vc.pageProtocol = MKMUSwiftAboutModel()
        return vc
    }
}
