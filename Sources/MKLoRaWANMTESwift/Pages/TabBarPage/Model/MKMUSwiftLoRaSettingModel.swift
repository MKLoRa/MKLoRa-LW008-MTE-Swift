//
//  MKMUSwiftLoRaSettingModel.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import UIKit

import MKBaseSwiftModule
import MKLoRaSwiftCommonModule

/// LoRa 设置页面数据模型（对应 OC `MKMULoRaSettingModel`）
public class MKMUSwiftLoRaSettingModel: MKLoRaSwiftFullSettingPageProtocol {

    /// 1:ABP,2:OTAA
    public var modem = 1

    /// OTAA模式/ABP模式
    public var devEUI = ""

    /// OTAA模式/ABP模式
    public var appEUI = ""

    /// OTAA模式
    public var appKey = ""

    /// OTAA模式/ABP模式
    public var devAddr = ""

    /// OTAA模式/ABP模式
    public var nwkSKey = ""

    /// OTAA模式/ABP模式
    public var appSKey = ""

    /// 0:AS923
    /// 1:AU915
    /// 2:EU868
    /// 3:KR920
    /// 4:IN865
    /// 5:US915
    /// 6:RU864
    /// 7:AS923-1
    /// 8:AS923-2
    /// 9:AS923-3
    /// 10:AS923-4
    public var region = 0

    /// 底部是否需要高级选项
    public var needAdvanceSetting = true

    /// 底部高级选项是否打开(needAdvanceSetting == true情况下)
    public var advancedStatus = false

    /// 当频段选择为US915和AU915时，CH设置项显示。US915默认显示值为8-15；AU915默认显示值为8-15.
    public var CHL = 0

    /// 当频段选择为US915,和AU915，CH设置项显示。US915默认显示值为8-15；AU915默认显示值为8-15.
    public var CHH = 0

    /// EU868,RU864
    public var dutyIsOn = false

    /// It is only used for EU868,KR920, IN865, RU864
    /// 0~15
    public var join: Int? = 0

    public var adrIsOn = false

    public var DRL: Int? = 0

    public var DRH: Int? = 0

    /// 1~255
    public var ackLimit: String? = ""

    /// 1~255
    public var ackDelay: String? = ""

    /// 0:非确认帧，1:确认帧，当前设备不显示该配置
    public var messageType = 0

    /// 0:classA，1:classC，当前设备不显示该配置
    public var classType = 0

    /// 0:Third Party NS    1:MOKO IoT DM
    public var platform: Int? = 0

    /// Gateway ID
    public var gatewayEUI: String? = ""

    /// 1/2，当前设备固定使用1
    public var transmissions: Int? = 1

    /// 0~3，当前设备不显示该配置
    public var retransmission: Int? = 0

    private let readQueue = DispatchQueue(label: "loraParamsQueue")

    private let semaphore = DispatchSemaphore(value: 0)

    public init() {}

    // MARK: - FullSetting 支持项

    public var supportClassType: Bool { false }

    public var supportMessageType: Bool { false }

    public var supportServerPlatform: Bool { true }

    public var supportMaxRetransmissionTimes: Bool { false }

    public var supportADRACK: Bool { true }

    public var supportTransmissions: Bool { false }

    public func CHNoteMsg() -> String {
        "*It is only used for US915,AU915"
    }

    public func dutyCycleNoteMsg() -> String {
        "*It is only used for EU868 and RU864. Off: The uplink report interval will not be limit by region freqency. On:The uplink report interval will be limit by region freqency."
    }

    public func DRForJoinNoteMsg() -> String {
        "*It is only used for EU868,KR920, IN865, RU864."
    }

    public var mokoDevEUI: String {
        let macAddress = MKMUSwiftConnectModel.shared.macAddress.replacingOccurrences(of: ":", with: "")
        guard macAddress.count >= 12 else { return "" }
        let prefix = String(macAddress.prefix(6))
        let suffix = String(macAddress.suffix(6))
        return (prefix + "FFFF" + suffix).uppercased()
    }

    public var account: String {
        MKMUSwiftCloudService.shared.service?.account ?? ""
    }

    public var isLoggedIn: Bool {
        MKMUSwiftCloudService.shared.service?.isLoggedIn ?? false
    }

    public func showLogin(from viewController: UIViewController, completion: @escaping () -> Void) {
        MKMUSwiftCloudService.shared.service?.showLogin(from: viewController, completion: completion)
    }

    public func showLogout(from viewController: UIViewController, completion: @escaping () -> Void) {
        MKMUSwiftCloudService.shared.service?.showLogout(from: viewController, completion: completion)
    }

    public func addDeviceToCloud(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        let createModel = MKMUSwiftCreateLoRaDeviceModel()
        createModel.macAddress = MKMUSwiftConnectModel.shared.macAddress
        createModel.gwId = gatewayEUI ?? ""
        createModel.region = region
        createModel.username = account

        let params = createModel.params()
        if let error = params["error"] as? String, MKValid.isStringValid(error) {
            failedBlock(NSError(domain: "loraParams",
                                code: -999,
                                userInfo: ["errorInfo": error]))
            return
        }
        guard let service = MKMUSwiftCloudService.shared.service else {
            failedBlock(NSError(domain: "loraParams",
                                code: -999,
                                userInfo: ["errorInfo": "Add Device To Cloud Error"]))
            return
        }
        service.addLoRaDevice(params: params, sucBlock: sucBlock, failedBlock: failedBlock)
    }

    // MARK: - public method

    /// 原 MTE Region 索引，用于保留设备读写、默认值和参数校验行为
    private var deviceRegion: Int {
        if (platform ?? 0) == 0 {
            //Third Party NS
            return region
        }
        //MOKO IoT DM
        if region == 0 {
            //AS923
            return 0
        }
        if region == 1 {
            //EU868
            return 2
        }
        if region == 2 || region == 3 {
            //US915 FSB1、US915 FSB2
            return 5
        }
        //AU915 FSB1、AU915 FSB2
        return 1
    }

    public func currentRegion() -> Int {
        let region = deviceRegion
        return (region >= 2 ? region + 3 : region)
    }

    public func regionList() -> [String] {
        if (platform ?? 0) == 0 {
            //Third Party NS
            return ["AS923", "AU915", "EU868", "KR920", "IN865", "US915", "RU864", "AS923-1", "AS923-2", "AS923-3", "AS923-4"]
        }
        //MOKO IoT DM
        return ["AS923", "EU868", "US915 FSB1", "US915 FSB2", "AU915 FSB1", "AU915 FSB2"]
    }

    public func regionListIndex() -> Int {
        region
    }

    /// 设置项显隐使用标准 region 值，本产品内部保存的是简化值
    public func canonicalRegion() -> Int {
        currentRegion()
    }

    /// 用户主动选择了region，底部高级设置需要按照需求设置为默认值
    public func configAdvanceSettingDefaultParams() {
        let region = deviceRegion
        CHL = 0
        if region == 1 || region == 5 {
            //AU915、US915
            CHL = 8
            CHH = 15
        } else if region == 2 || region == 3 || region == 4 {
            //EU868、KR920、IN865
            CHH = 2
        } else if region == 0 || region == 6 || region == 7
            || region == 8 || region == 9 || region == 10 {
            //AS923、RU864、AS923-1、AS923-2、AS923-3、AS923-4
            CHH = 1
        }
        dutyIsOn = false

        adrIsOn = true
        if region == 0 || region == 1 || region == 7
            || region == 8 || region == 9 || region == 10 {
            //AS923、AU915、AS923-1、AS923-2、AS923-3、AS923-4
            join = 2
            DRL = 2
            DRH = 2
        } else {
            join = 0
            DRL = 0
            DRH = 0
        }
    }

    public func CHLValueList() -> [String] {
        let region = deviceRegion
        if region == 1 || region == 5 {
            //AU915、US915
            return loadStringWithMaxValue(63)
        }
        if region == 2 || region == 3 || region == 4 {
            //EU868、KR920、IN865
            return loadStringWithMaxValue(2)
        }
        //RU864、AS923
        return loadStringWithMaxValue(1)
    }

    public func CHHValueList() -> [String] {
        let chlList = CHLValueList()
        guard CHL < chlList.count else { return [] }
        return Array(chlList[CHL...])
    }

    public func DRValueList() -> [String] {
        let region = deviceRegion
        if region == 0 || region == 7
            || region == 8 || region == 9 || region == 10 {
            //AS923、AS923-1、AS923-2、AS923-3、AS923-4
            return ["2", "3", "4", "5"]
        }
        if region == 1 {
            //AU915
            return ["2", "3", "4", "5", "6"]
        }
        if region == 5 {
            //US915
            return loadStringWithMaxValue(4)
        }
        return loadStringWithMaxValue(5)
    }

    public func DRLValueList() -> [String] {
        DRValueList()
    }

    public func DRHValueList() -> [String] {
        let drlList = DRLValueList()
        var lowIndex = 0
        for (i, value) in drlList.enumerated() where DRL == Int(value) {
            lowIndex = i
            break
        }
        guard lowIndex < drlList.count else { return [] }
        return Array(drlList[lowIndex...])
    }

    // MARK: - readData

    public func readData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.readModem() {
                self.operationFailedBlockWithMsg("Read Modem Error", block: failedBlock)
                return
            }
            if !self.readRegion() {
                self.operationFailedBlockWithMsg("Read Region Error", block: failedBlock)
                return
            }
            if !self.readDevEUI() {
                self.operationFailedBlockWithMsg("Read DevEUI Error", block: failedBlock)
                return
            }
            if !self.readAppEUI() {
                self.operationFailedBlockWithMsg("Read AppEUI Error", block: failedBlock)
                return
            }
            if !self.readAppKey() {
                self.operationFailedBlockWithMsg("Read AppKey Error", block: failedBlock)
                return
            }
            if !self.readDevAddr() {
                self.operationFailedBlockWithMsg("Read Region Error", block: failedBlock)
                return
            }
            if !self.readAppSkey() {
                self.operationFailedBlockWithMsg("Read AppSKEY Error", block: failedBlock)
                return
            }
            if !self.readNwkSkey() {
                self.operationFailedBlockWithMsg("Read NWKSKEY Error", block: failedBlock)
                return
            }
            if !self.needAdvanceSetting {
                DispatchQueue.main.async {
                    sucBlock()
                }
                return
            }
            if self.deviceRegion == 1 || self.deviceRegion == 5 {
                //US915、AU915
                if !self.readCHValue() {
                    self.operationFailedBlockWithMsg("Read CH Error", block: failedBlock)
                    return
                }
            }
            //Duty-cycle
            if self.deviceRegion == 2 || self.deviceRegion == 6 {
                //EU868,RU864
                if !self.readDutyStatus() {
                    self.operationFailedBlockWithMsg("Read Duty Cycle Error", block: failedBlock)
                    return
                }
            }
            if self.deviceRegion == 2 || self.deviceRegion == 3
                || self.deviceRegion == 4 || self.deviceRegion == 6 {
                //EU868,KR920, IN865, RU864
                if !self.readJoinValue() {
                    self.operationFailedBlockWithMsg("Read Dr For Join Error", block: failedBlock)
                    return
                }
            }
            if !self.readUplinkStrategy() {
                self.operationFailedBlockWithMsg("Read Uplink  Strategy Error", block: failedBlock)
                return
            }
            if !self.readACKLimit() {
                self.operationFailedBlockWithMsg("Read ADR ACK LIMIT Error", block: failedBlock)
                return
            }
            if !self.readACKDelay() {
                self.operationFailedBlockWithMsg("Read ADR ACK DELAY Error", block: failedBlock)
                return
            }
            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - configData

    public func configData(sucBlock: @escaping () -> Void, failedBlock: @escaping (NSError) -> Void) {
        readQueue.async {
            if !self.checkParams() {
                self.operationFailedBlockWithMsg("Opps！Save failed. Please check the input characters and try again.", block: failedBlock)
                return
            }
            if !self.configModem() {
                self.operationFailedBlockWithMsg("Config Modem Error", block: failedBlock)
                return
            }
            if !self.configRegion() {
                self.operationFailedBlockWithMsg("Config Region Error", block: failedBlock)
                return
            }
            if !self.configDevEUI() {
                self.operationFailedBlockWithMsg("Config DevEUI Error", block: failedBlock)
                return
            }
            if !self.configAppEUI() {
                self.operationFailedBlockWithMsg("Config AppEUI Error", block: failedBlock)
                return
            }
            if self.modem == 1 {
                //ABP
                if !self.configDevAddr() {
                    self.operationFailedBlockWithMsg("Config Region Error", block: failedBlock)
                    return
                }
                if !self.configAppSkey() {
                    self.operationFailedBlockWithMsg("Config AppSKEY Error", block: failedBlock)
                    return
                }
                if !self.configNwkSkey() {
                    self.operationFailedBlockWithMsg("Config NWKSKEY Error", block: failedBlock)
                    return
                }
            } else if self.modem == 2 {
                //OTAA
                if !self.configAppKey() {
                    self.operationFailedBlockWithMsg("Config AppKey Error", block: failedBlock)
                    return
                }
            }

            if !self.needAdvanceSetting {
                if !self.restartDevice() {
                    self.operationFailedBlockWithMsg("Connect network error", block: failedBlock)
                    return
                }
                DispatchQueue.main.async {
                    sucBlock()
                }
                return
            }
            if self.deviceRegion == 1 || self.deviceRegion == 5 {
                //AU915、US915
                if !self.configCHValue() {
                    self.operationFailedBlockWithMsg("Config CH Error", block: failedBlock)
                    return
                }
            }
            if self.deviceRegion == 2 || self.deviceRegion == 6 {
                //EU868,RU864
                if !self.configDutyStatus() {
                    self.operationFailedBlockWithMsg("Config Duty Cycle Error", block: failedBlock)
                    return
                }
            }

            if self.deviceRegion == 2 || self.deviceRegion == 3
                || self.deviceRegion == 4 || self.deviceRegion == 6 {
                //EU868,KR920, IN865, RU864
                if !self.configJoinValue() {
                    self.operationFailedBlockWithMsg("Config DR For Join Error", block: failedBlock)
                    return
                }
            }
            if !self.configUplinkStrategy() {
                self.operationFailedBlockWithMsg("Config Uplink  Strategy Error", block: failedBlock)
                return
            }
            if !self.configACKLimit() {
                self.operationFailedBlockWithMsg("Config ADR ACK LIMIT Error", block: failedBlock)
                return
            }
            if !self.configACKDelay() {
                self.operationFailedBlockWithMsg("Config ADR ACK DELAY Error", block: failedBlock)
                return
            }
            if !self.restartDevice() {
                self.operationFailedBlockWithMsg("Connect network error", block: failedBlock)
                return
            }
            DispatchQueue.main.async {
                sucBlock()
            }
        }
    }

    // MARK: - interface

    private func readModem() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanModem(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.modem = MKMUSwiftValue.int(result?["modem"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configModem() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configModem(MKMUSwiftLoRaWANModem(rawValue: modem - 1) ?? .abp, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readRegion() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanRegion(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            var region = MKMUSwiftValue.int(result?["region"])
            if (self.platform ?? 0) == 1 {
                //MOKO IoT DM：设备返回通用 region，需要换算成 DM 列表下标
                if region == 5 {
                    region = 1
                } else if region == 8 {
                    region = 2
                } else if region == 1 {
                    region = 4
                } else if region != 0 {
                    region = 0
                }
            } else {
                region = self.exchangeRegion(region)
            }
            self.region = region
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configRegion() -> Bool {
        var success = false
        let region = MKMUSwiftLoRaWANRegion(rawValue: deviceRegion) ?? .as923
        MKMUSwiftInterface.mu_configRegion(region, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readDevEUI() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanDEVEUI(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.devEUI = MKValid.safeString(result?["devEUI"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configDevEUI() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configDEVEUI(devEUI, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readAppEUI() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanAPPEUI(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.appEUI = MKValid.safeString(result?["appEUI"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configAppEUI() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configAPPEUI(appEUI, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readAppKey() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanAPPKEY(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.appKey = MKValid.safeString(result?["appKey"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configAppKey() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configAPPKEY(appKey, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readDevAddr() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanDEVADDR(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.devAddr = MKValid.safeString(result?["devAddr"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configDevAddr() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configDEVADDR(devAddr, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readAppSkey() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanAPPSKEY(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.appSKey = MKValid.safeString(result?["appSkey"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configAppSkey() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configAPPSKEY(appSKey, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readNwkSkey() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanNWKSKEY(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.nwkSKey = MKValid.safeString(result?["nwkSkey"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configNwkSkey() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configNWKSKEY(nwkSKey, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readCHValue() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanCH(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.CHL = MKMUSwiftValue.int(result?["CHL"])
            self.CHH = MKMUSwiftValue.int(result?["CHH"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configCHValue() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configCHL(CHL, CHH: CHH, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readDutyStatus() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanDutyCycleStatus(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.dutyIsOn = (result?["isOn"] as? Bool) ?? false
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configDutyStatus() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configDutyCycleStatus(dutyIsOn, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readJoinValue() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanDR(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.join = MKMUSwiftValue.int(result?["DR"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configJoinValue() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configDR(join ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readUplinkStrategy() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanUplinkStrategy(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.adrIsOn = (result?["isOn"] as? Bool) ?? false
            self.DRL = MKMUSwiftValue.int(result?["DRL"])
            self.DRH = MKMUSwiftValue.int(result?["DRH"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configUplinkStrategy() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configUplinkStrategy(adrIsOn,
                                                    transmissions: 1,
                                                    DRL: DRL ?? 0,
                                                    DRH: DRH ?? 0,
                                                    sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readACKLimit() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanADRACKLimit(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.ackLimit = MKValid.safeString(result?["value"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configACKLimit() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configLorawanADRACKLimit(Int(ackLimit ?? "") ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func readACKDelay() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_readLorawanADRACKDelay(sucBlock: { returnData in
            success = true
            let result = (returnData as? [String: Any])?["result"] as? [String: Any]
            self.ackDelay = MKValid.safeString(result?["value"])
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func configACKDelay() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_configLorawanADRACKDelay(Int(ackDelay ?? "") ?? 0, sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    private func restartDevice() -> Bool {
        var success = false
        MKMUSwiftInterface.mu_restartDevice(sucBlock: {
            success = true
            self.semaphore.signal()
        }, failedBlock: { _ in
            self.semaphore.signal()
        })
        _ = semaphore.wait(timeout: .distantFuture)
        return success
    }

    // MARK: - private method

    private func operationFailedBlockWithMsg(_ msg: String, block: @escaping (NSError) -> Void) {
        DispatchQueue.main.async {
            let error = NSError(domain: "loraParams",
                                code: -999,
                                userInfo: ["errorInfo": msg])
            block(error)
        }
    }

    private func checkParams() -> Bool {
        //0:ABP,1:OTAA
        if modem != 1 && modem != 2 {
            return false
        }
        if !MKValid.isStringValid(devEUI) || devEUI.count != 16 {
            return false
        }
        if !MKValid.isStringValid(appEUI) || appEUI.count != 16 {
            return false
        }
        if modem == 1 {
            //ABP
            if !MKValid.isStringValid(devAddr) || devAddr.count != 8 {
                return false
            }
            if !MKValid.isStringValid(nwkSKey) || nwkSKey.count != 32 {
                return false
            }
            if !MKValid.isStringValid(appSKey) || appSKey.count != 32 {
                return false
            }
        } else {
            //OTAA
            if !MKValid.isStringValid(appKey) || appKey.count != 32 {
                return false
            }
        }
        if (platform ?? 0) == 0 {
            if region < 0 || region > 10 {
                return false
            }
        } else {
            if region < 0 || region > 5 {
                return false
            }
        }

        if needAdvanceSetting {
            if deviceRegion == 1 || deviceRegion == 5 {
                if CHL < 0 || CHL > 95 || CHH < CHL || CHH > 95 {
                    return false
                }
            }
            if deviceRegion == 0 || deviceRegion == 2 || deviceRegion == 3 || deviceRegion == 4
                || deviceRegion == 7
                || deviceRegion == 8 || deviceRegion == 9 || deviceRegion == 10 {
                //EU868,KR920, IN865, RU864、AS923-1、AS923-2、AS923-3、AS923-4
                if (join ?? 0) < 0 || (join ?? 0) > 5 {
                    return false
                }
            }
            if (DRL ?? 0) < 0 || (DRL ?? 0) > 6 || (DRH ?? 0) < (DRL ?? 0) || (DRH ?? 0) > 6 {
                return false
            }
            if !MKValid.isStringValid(ackLimit) || (Int(ackLimit ?? "") ?? 0) < 1 || (Int(ackLimit ?? "") ?? 0) > 255 {
                return false
            }
            if !MKValid.isStringValid(ackDelay) || (Int(ackDelay ?? "") ?? 0) < 1 || (Int(ackDelay ?? "") ?? 0) > 255 {
                return false
            }
        }
        return true
    }

    private func loadStringWithMaxValue(_ max: Int) -> [String] {
        var list: [String] = []
        for i in 0...max {
            list.append("\(i)")
        }
        return list
    }

    private func exchangeRegion(_ region: Int) -> Int {
        if region == 0 || region == 1 {
            return region
        }
        return (region - 3)
    }
}
