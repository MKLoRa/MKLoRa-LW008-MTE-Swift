//
//  MKMUSwiftTaskAdopterKey.swift
//  MKLoRaWANMTESwiftSDK
//
//  Created by aa on 2026/12/18.
//

import Foundation

/// 任务解析字典的 key（对应 OC `mk_mu_totalNumKey` / `mk_mu_totalIndexKey` / `mk_mu_contentKey`）
public enum MKMUSwiftTaskAdopterKey {
    /// 分帧数据总条数
    public static let totalNum = "mk_mu_totalNumKey"
    /// 分帧数据当前序号
    public static let totalIndex = "mk_mu_totalIndexKey"
    /// 分帧数据内容
    public static let content = "mk_mu_contentKey"
}
