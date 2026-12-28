//
//  MKMUSwiftOperationID.swift
//  MKLoRaWANMTESwiftSDK
//
//  Created by aa on 2026/12/23.
//

import Foundation

/// 通信任务 ID（对应 OC `mk_mu_taskOperationID`）
public enum MKMUSwiftTaskOperationID: Int, CaseIterable, Sendable {
    case `default` = 0

    // MARK: - Read
    /// 读取产品型号
    case readDeviceModel = 1
    /// 读取固件版本
    case readFirmware = 2
    /// 读取硬件类型
    case readHardware = 3
    /// 读取软件版本
    case readSoftware = 4
    /// 读取厂商信息
    case readManufacturer = 5
    /// 读取产品类型
    case readDeviceType = 6

    // MARK: - 系统参数读取
    /// 读取mac地址
    case readMacAddress = 7
    /// 读取时区
    case readTimeZone = 8
    /// 读取设备心跳间隔
    case readHeartbeatInterval = 9
    /// 读取指示灯开关状态
    case readIndicatorSettings = 10
    /// 读取磁铁开机方式选择
    case readMagnetTurnOnMethod = 11
    /// 读取霍尔关机功能
    case readHallPowerOffStatus = 12
    /// 读取关机信息上报状态
    case readShutdownPayloadStatus = 13
    /// 读取三轴唤醒条件
    case readThreeAxisWakeupConditions = 14
    /// 读取运动检测判断条件
    case readThreeAxisMotionParameters = 15
    /// 读取电池电量
    case readBatteryVoltage = 16
    /// 读取产测状态
    case readPCBAStatus = 17
    /// 读取自检故障原因
    case readSelftestStatus = 18

    // MARK: - 电池管理参数
    /// 读取电池电量消耗
    case readBatteryInformation = 19
    /// 读取上一周期电池电量消耗
    case readLastCycleBatteryInformation = 20
    /// 读取所有周期电池电量消耗
    case readAllCycleBatteryInformation = 21
    /// 读取低电百分比
    case readLowPowerPrompt = 22
    /// 读取低电触发心跳开关状态
    case readLowPowerPayloadStatus = 23
    /// 读取低电状态下低电信息包上报间隔
    case readLowPowerPayloadInterval = 24
    /// 读取充电自动开机功能
    case readAutoPowerOnAfterCharging = 25

    // MARK: - 蓝牙参数读取
    /// 读取连接是否需要密码
    case readConnectationNeedPassword = 26
    /// 读取连接密码
    case readPassword = 27
    /// 读取蓝牙广播超时时间
    case readBroadcastTimeout = 28
    /// 读取Beacon模式开关
    case readBeaconStatus = 29
    /// 读取广播间隔
    case readAdvInterval = 30
    /// 读取蓝牙TX Power
    case readTxPower = 31
    /// 读取广播名称
    case readDeviceName = 32

    // MARK: - 模式相关参数读取
    /// 读取工作模式
    case readWorkMode = 33
    /// 读取待机模式定位策略
    case readStandbyModePositioningStrategy = 34
    /// 读取定期模式定位策略
    case readPeriodicModePositioningStrategy = 35
    /// 读取定期模式上报间隔
    case readPeriodicModeReportInterval = 36
    /// 读取定时模式定位策略
    case readTimingModePositioningStrategy = 37
    /// 读取定时模式时间点
    case readTimingModeReportingTimePoint = 38
    /// 读取运动模式-运动开始事件信息开关
    case readMotionModeEventsNotifyEventOnStart = 39
    /// 读取运动模式-运动开始定位开关
    case readMotionModeEventsFixOnStart = 40
    /// 读取运动开始定位策略
    case readMotionModePosStrategyOnStart = 41
    /// 读取运动开始定位上报次数
    case readMotionModeNumberOfFixOnStart = 42
    /// 读取运动模式-运动中事件信息开关
    case readMotionModeEventsNotifyEventInTrip = 43
    /// 读取运动模式-运动中定位开关
    case readMotionModeEventsFixInTrip = 44
    /// 读取运动中定位策略
    case readMotionModePosStrategyInTrip = 45
    /// 读取运动中定位间隔
    case readMotionModeReportIntervalInTrip = 46
    /// 读取运动模式-运动结束事件信息开关
    case readMotionModeEventsNotifyEventOnEnd = 47
    /// 读取运动模式-运动结束定位开关
    case readMotionModeEventsFixOnEnd = 48
    /// 读取运动结束定位策略
    case readMotionModePosStrategyOnEnd = 49
    /// 读取运动结束定位间隔
    case readMotionModeReportIntervalOnEnd = 50
    /// 读取运动结束定位次数
    case readMotionModeNumberOfFixOnEnd = 51
    /// 读取运动结束判断时间
    case readMotionModeTripEndTimeout = 52
    /// 读取运动模式-静止定位开关
    case readMotionModeEventsFixOnStationaryState = 53
    /// 读取运动静止状态定位策略
    case readPosStrategyOnStationary = 54
    /// 读取运动禁止状态上报间隔
    case readReportIntervalOnStationary = 55
    /// 读取定时+定期模式-定位策略
    case readTimeSegmentedModeStrategy = 56
    /// 读取定时+定期模式-定时时间段
    case readTimeSegmentedModeTimePeriodSetting = 57

    // MARK: - 蓝牙扫描过滤参数读取
    /// 读取RSSI过滤规则
    case readRssiFilterValue = 58
    /// 读取广播内容过滤逻辑
    case readFilterRelationship = 59
    /// 读取过滤设备类型开关
    case readFilterTypeStatus = 60
    /// 读取精准过滤MAC开关
    case readFilterByMacPreciseMatch = 61
    /// 读取反向过滤MAC开关
    case readFilterByMacReverseFilter = 62
    /// 读取MAC过滤列表
    case readFilterMACAddressList = 63
    /// 读取精准过滤ADV Name开关
    case readFilterByAdvNamePreciseMatch = 64
    /// 读取反向过滤ADV Name开关
    case readFilterByAdvNameReverseFilter = 65
    /// 读取ADV Name过滤列表
    case readFilterAdvNameList = 66
    /// 读取iBeacon类型过滤开关
    case readFilterByBeaconStatus = 67
    /// 读取iBeacon类型Major范围
    case readFilterByBeaconMajorRange = 68
    /// 读取iBeacon类型Minor范围
    case readFilterByBeaconMinorRange = 69
    /// 读取iBeacon类型UUID
    case readFilterByBeaconUUID = 70
    /// 读取UID类型过滤开关
    case readFilterByUIDStatus = 71
    /// 读取UID类型过滤的Namespace ID
    case readFilterByUIDNamespaceID = 72
    /// 读取UID类型过滤的Instance ID
    case readFilterByUIDInstanceID = 73
    /// 读取URL类型过滤开关
    case readFilterByURLStatus = 74
    /// 读取URL过滤的内容
    case readFilterByURLContent = 75
    /// 读取TLM过滤开关
    case readFilterByTLMStatus = 76
    /// 读取TLM过滤类型
    case readFilterByTLMVersion = 77
    /// 读取BXP-iBeacon类型过滤开关
    case readFilterByBXPBeaconStatus = 78
    /// 读取BXP-iBeacon类型Major范围
    case readFilterByBXPBeaconMajorRange = 79
    /// 读取BXP-iBeacon类型Minor范围
    case readFilterByBXPBeaconMinorRange = 80
    /// 读取BXP-iBeacon类型UUID
    case readFilterByBXPBeaconUUID = 81
    /// 读取BeaconX Pro-ACC设备过滤开关
    case readBXPAccFilterStatus = 82
    /// 读取BeaconX Pro-T&H设备过滤开关
    case readBXPTHFilterStatus = 83
    /// 读取BXP-DeviceInfo过滤条件开关
    case readBXPDeviceInfoFilterStatus = 84
    /// 读取BXP-Button过滤条件开关
    case readBXPButtonFilterStatus = 85
    /// 读取BXP-Button报警过滤开关
    case readBXPButtonAlarmFilterStatus = 86
    /// 读取BXP-T&S TagID类型开关
    case readFilterByBXPTagIDStatus = 87
    /// 读取BXP-T&S TagID类型精准过滤tagID开关
    case readPreciseMatchTagIDStatus = 88
    /// 读取读取BXP-T&S TagID类型反向过滤tagID开关
    case readReverseFilterTagIDStatus = 89
    /// 读取BXP-T&S TagID过滤规则
    case readFilterBXPTagIDList = 90
    /// 读取BXP-TOF设备过滤开关
    case readFilterBXPTofStatus = 91
    /// 读取BXP-TOF设备过滤MFG code
    case readFilterBXPTofMfgCodeList = 92
    /// 读取PIR过滤开关
    case readFilterByPirStatus = 93
    /// 读取PIR设备过滤sensor_detection_status
    case readFilterByPirDetectionStatus = 94
    /// 读取PIR设备过滤sensor_sensitivity
    case readFilterByPirSensorSensitivity = 95
    /// 读取PIR设备过滤door_status
    case readFilterByPirDoorStatus = 96
    /// 读取PIR设备过滤delay_response_status
    case readFilterByPirDelayResponseStatus = 97
    /// 读取PIR设备Major过滤范围
    case readFilterByPirMajorRange = 98
    /// 读取PIR设备Minor过滤范围
    case readFilterByPirMinorRange = 99
    /// 读取Other过滤条件开关
    case readFilterByOtherStatus = 100
    /// 读取Other过滤条件的逻辑关系
    case readFilterByOtherRelationship = 101
    /// 读取Other的过滤条件列表
    case readFilterByOtherConditions = 102

    // MARK: - 定位参数读取
    /// 读取离线定位功能开关状态
    case readOfflineFixStatus = 103
    /// 读取GPS极限上传开关
    case readGpsLimitUploadStatus = 104
    /// 读取室外蓝牙定位上报间隔
    case readOutdoorBLEReportInterval = 105
    /// 读取室外GPS定位上报间隔
    case readOutdoorGPSReportInterval = 106
    /// 读取蓝牙定位机制
    case readBluetoothFixMechanism = 107
    /// 读取蓝牙定位超时时间
    case readBlePositioningTimeout = 108
    /// 读取蓝牙定位成功MAC数量
    case readBlePositioningNumberOfMac = 109
    /// 读取蓝牙beacon电压上报开关
    case readBeaconVoltageReportInBleFix = 110
    /// 读取GPS定位超时时间
    case readGPSFixPositioningTimeout = 111
    /// 读取GPS定位PDOP
    case readGPSFixPDOP = 112

    // MARK: - 设备控制参数配置
    /// 关机
    case powerOff = 113
    /// 配置设备重新入网
    case restartDevice = 114
    /// 设备恢复出厂设置
    case factoryReset = 115
    /// 配置时间戳
    case configDeviceTime = 116
    /// 配置时区
    case configTimeZone = 117
    /// 配置设备心跳间隔
    case configHeartbeatInterval = 118
    /// 配置指示灯开关状态
    case configIndicatorSettings = 119
    /// 配置磁铁开机方式选择
    case configMagnetTurnOnMethod = 120
    /// 配置霍尔关机功能
    case configHallPowerOffStatus = 121
    /// 配置关机信息上报状态
    case configShutdownPayloadStatus = 122
    /// 配置三轴唤醒条件
    case configThreeAxisWakeupConditions = 123
    /// 配置运动检测判断
    case configThreeAxisMotionParameters = 124

    // MARK: - 电池管理
    /// 清除电池电量数据
    case batteryReset = 125
    /// 配置低电百分比
    case configLowPowerPrompt = 126
    /// 配置低电触发心跳开关状态
    case configLowPowerPayloadStatus = 127
    /// 配置低电状态下低电信息包上报间隔
    case configLowPowerPayloadInterval = 128
    /// 配置充电自动开机功能
    case configAutoPowerOnAfterCharging = 129

    // MARK: - 蓝牙参数配置
    /// 配置是否需要连接密码
    case configNeedPassword = 130
    /// 配置连接密码
    case configPassword = 131
    /// 配置蓝牙广播超时时间
    case configBroadcastTimeout = 132
    /// 配置Beacon模式开关
    case configBeaconStatus = 133
    /// 配置广播间隔
    case configAdvInterval = 134
    /// 配置蓝牙TX Power
    case configTxPower = 135
    /// 配置蓝牙广播名称
    case configDeviceName = 136

    // MARK: - 配置模式相关参数
    /// 配置工作模式
    case configWorkMode = 137
    /// 配置待机模式定位策略
    case configStandbyModePositioningStrategy = 138
    /// 配置定期模式定位策略
    case configPeriodicModePositioningStrategy = 139
    /// 配置定期模式上报间隔
    case configPeriodicModeReportInterval = 140
    /// 配置定时模式定位策略
    case configTimingModePositioningStrategy = 141
    /// 配置定时模式时间点
    case configTimingModeReportingTimePoint = 142
    /// 配置运动模式-运动开始事件信息开关
    case configMotionModeEventsNotifyEventOnStart = 143
    /// 配置运动模式-运动开始定位开关
    case configMotionModeEventsFixOnStart = 144
    /// 配置运动开始定位策略
    case configMotionModePosStrategyOnStart = 145
    /// 配置运动开始定位上报次数
    case configMotionModeNumberOfFixOnStart = 146
    /// 配置运动模式-运动中事件信息开关
    case configMotionModeEventsNotifyEventInTrip = 147
    /// 配置运动模式-运动中定位开关
    case configMotionModeEventsFixInTrip = 148
    /// 配置运动中定位策略
    case configMotionModePosStrategyInTrip = 149
    /// 配置运动中定位间隔
    case configMotionModeReportIntervalInTrip = 150
    /// 配置运动模式-运动结束事件信息开关
    case configMotionModeEventsNotifyEventOnEnd = 151
    /// 配置运动模式-运动结束定位开关
    case configMotionModeEventsFixOnEnd = 152
    /// 配置运动结束定位策略
    case configMotionModePosStrategyOnEnd = 153
    /// 配置运动结束定位间隔
    case configMotionModeReportIntervalOnEnd = 154
    /// 配置运动结束定位次数
    case configMotionModeNumberOfFixOnEnd = 155
    /// 配置运动结束判断时间
    case configMotionModeTripEndTimeout = 156
    /// 配置运动模式-静止定位开关
    case configMotionModeEventsFixOnStationaryState = 157
    /// 配置运动静止状态定位策略
    case configPosStrategyOnStationary = 158
    /// 配置运动禁止状态上报间隔
    case configReportIntervalOnStationary = 159
    /// 配置定时+定期模式-定位策略
    case configTimeSegmentedModeStrategy = 160
    /// 配置定时+定期模式-定时时间段
    case configTimeSegmentedModeTimePeriodSetting = 161

    // MARK: - 蓝牙扫描过滤参数配置
    /// 配置rssi过滤规则
    case configRssiFilterValue = 162
    /// 配置广播内容过滤逻辑
    case configFilterRelationship = 163
    /// 配置精准过滤MAC开关
    case configFilterByMacPreciseMatch = 164
    /// 配置反向过滤MAC开关
    case configFilterByMacReverseFilter = 165
    /// 配置MAC过滤规则
    case configFilterMACAddressList = 166
    /// 配置精准过滤Adv Name开关
    case configFilterByAdvNamePreciseMatch = 167
    /// 配置反向过滤Adv Name开关
    case configFilterByAdvNameReverseFilter = 168
    /// 配置Adv Name过滤规则
    case configFilterAdvNameList = 169
    /// 配置iBeacon类型过滤开关
    case configFilterByBeaconStatus = 170
    /// 配置iBeacon类型过滤的Major范围
    case configFilterByBeaconMajor = 171
    /// 配置iBeacon类型过滤的Minor范围
    case configFilterByBeaconMinor = 172
    /// 配置iBeacon类型过滤的UUID
    case configFilterByBeaconUUID = 173
    /// 配置UID类型过滤的开关状态
    case configFilterByUIDStatus = 174
    /// 配置UID类型过滤的Namespace ID
    case configFilterByUIDNamespaceID = 175
    /// 配置UID类型过滤的Instance ID
    case configFilterByUIDInstanceID = 176
    /// 配置URL类型过滤的开关状态
    case configFilterByURLStatus = 177
    /// 配置URL类型过滤的内容
    case configFilterByURLContent = 178
    /// 配置TLM过滤开关
    case configFilterByTLMStatus = 179
    /// 配置TLM过滤数据类型
    case configFilterByTLMVersion = 180
    /// 配置BXP-iBeacon类型过滤开关
    case configFilterByBXPBeaconStatus = 181
    /// 配置BXP-iBeacon类型过滤的Major范围
    case configFilterByBXPBeaconMajor = 182
    /// 配置BXP-iBeacon类型过滤的Minor范围
    case configFilterByBXPBeaconMinor = 183
    /// 配置BXP-iBeacon类型过滤的UUID
    case configFilterByBXPBeaconUUID = 184
    /// 配置BeaconX Pro-ACC设备过滤开关
    case configBXPAccFilterStatus = 185
    /// 配置BeaconX Pro-TH设备过滤开关
    case configBXPTHFilterStatus = 186
    /// 配置BXP-DeviceInfo过滤开关
    case configFilterByBXPDeviceInfoStatus = 187
    /// 配置BXP-Button过滤开关
    case configFilterByBXPButtonStatus = 188
    /// 配置BXP-Button类型过滤内容
    case configFilterByBXPButtonAlarmStatus = 189
    /// 配置BXP-T&S TagID类型过滤开关
    case configFilterByBXPTagIDStatus = 190
    /// 配置BXP-T&S TagID类型精准过滤Tag-ID开关
    case configPreciseMatchTagIDStatus = 191
    /// 配置BXP-T&S TagID类型反向过滤Tag-ID开关
    case configReverseFilterTagIDStatus = 192
    /// 配置BXP-T&S TagID过滤规则
    case configFilterBXPTagIDList = 193
    /// 配置BXP-TOF设备过滤开关
    case configFilterByTofStatus = 194
    /// 配置BXP-TOF设备过滤开关
    case configFilterBXPTofList = 195
    /// 配置PIR设备过滤开关
    case configFilterByPirStatus = 196
    /// 配置PIR设备过滤sensor_detection_status
    case configFilterByPirDetectionStatus = 197
    /// 配置PIR设备过滤sensor_sensitivity
    case configFilterByPirSensorSensitivity = 198
    /// 配置PIR设备过滤door_status
    case configFilterByPirDoorStatus = 199
    /// 配置PIR设备过滤delay_response_status
    case configFilterByPirDelayResponseStatus = 200
    /// 配置PIR设备Major过滤范围
    case configFilterByPirMajor = 201
    /// 配置PIR设备Minor过滤范围
    case configFilterByPirMinor = 202
    /// 配置Other过滤关系开关
    case configFilterByOtherStatus = 203
    /// 配置Other过滤条件逻辑关系
    case configFilterByOtherRelationship = 204
    /// 配置Other过滤条件列表
    case configFilterByOtherConditions = 205

    // MARK: - 密码特征
    /// 连接设备时候发送密码
    case connectPassword = 206

    // MARK: - 设备LoRa参数读取
    /// 读取LoRaWAN网络状态
    case readLorawanNetworkStatus = 207
    /// 读取LoRaWAN频段
    case readLorawanRegion = 208
    /// 读取LoRaWAN入网类型
    case readLorawanModem = 209
    /// 读取LoRaWAN DEVEUI
    case readLorawanDEVEUI = 210
    /// 读取LoRaWAN APPEUI
    case readLorawanAPPEUI = 211
    /// 读取LoRaWAN APPKEY
    case readLorawanAPPKEY = 212
    /// 读取LoRaWAN DEVADDR
    case readLorawanDEVADDR = 213
    /// 读取LoRaWAN APPSKEY
    case readLorawanAPPSKEY = 214
    /// 读取LoRaWAN NWKSKEY
    case readLorawanNWKSKEY = 215
    /// 读取ADR_ACK_LIMIT
    case readLorawanADRACKLimit = 216
    /// 读取ADR_ACK_DELAY
    case readLorawanADRACKDelay = 217
    /// 读取LoRaWAN CH
    case readLorawanCH = 218
    /// 读取LoRaWAN DR
    case readLorawanDR = 219
    /// 读取LoRaWAN数据发送策略
    case readLorawanUplinkStrategy = 220
    /// 读取dutycyle
    case readLorawanDutyCycleStatus = 221
    /// 读取同步时间同步间隔
    case readLorawanDevTimeSyncInterval = 222
    /// 读取网络确认间隔
    case readLorawanNetworkCheckInterval = 223
    /// 读取心跳包上行配置
    case readHeartbeatPayloadData = 224
    /// 读取低电包上行配置
    case readLowPowerPayloadData = 225
    /// 读取事件信息包上行配置
    case readEventPayloadData = 226
    /// 读取定位包上行配置
    case readPositioningPayloadData = 227
    /// 读取震动检测包上行配置
    case readShockPayloadData = 228
    /// 读取闲置检测包上行配置
    case readManDownDetectionPayloadData = 229
    /// 读取GPS极限定位包上行配置
    case readGPSLimitPayloadData = 230

    // MARK: - 辅助功能读取
    /// 读取下行请求定位策略
    case readDownlinkPositioningStrategy = 231
    /// 读取震动检测状态
    case readShockDetectionStatus = 232
    /// 读取震动检测阈值
    case readShockThresholds = 233
    /// 读取震动上法间隔
    case readShockDetectionReportInterval = 234
    /// 读取震动次数判断间隔
    case readShockTimeout = 235
    /// 读取闲置功能使能
    case readManDownDetection = 236
    /// 读取闲置超时时间
    case readIdleDetectionTimeout = 237

    // MARK: - 设备LoRa参数配置
    /// 配置LoRaWAN的region
    case configRegion = 238
    /// 配置LoRaWAN的入网类型
    case configModem = 239
    /// 配置LoRaWAN的devEUI
    case configDEVEUI = 240
    /// 配置LoRaWAN的appEUI
    case configAPPEUI = 241
    /// 配置LoRaWAN的appKey
    case configAPPKEY = 242
    /// 配置LoRaWAN的DevAddr
    case configDEVADDR = 243
    /// 配置LoRaWAN的APPSKEY
    case configAPPSKEY = 244
    /// 配置LoRaWAN的NwkSKey
    case configNWKSKEY = 245
    /// 配置ADR_ACK_LIMIT
    case configLorawanADRACKLimit = 246
    /// 配置ADR_ACK_DELAY
    case configLorawanADRACKDelay = 247
    /// 配置LoRaWAN的CH值
    case configCHValue = 248
    /// 配置LoRaWAN的DR值
    case configDRValue = 249
    /// 配置LoRaWAN数据发送策略
    case configUplinkStrategy = 250
    /// 配置LoRaWAN的duty cycle
    case configDutyCycleStatus = 251
    /// 配置LoRaWAN的同步指令间隔
    case configTimeSyncInterval = 252
    /// 配置LoRaWAN的LinkCheckReq间隔
    case configNetworkCheckInterval = 253
    /// 配置心跳包上行配置
    case configHeartbeatPayload = 254
    /// 配置低电包上行配置
    case configLowPowerPayload = 255
    /// 配置事件信息包上行配置
    case configEventPayloadWithMessageType = 256
    /// 配置定位包上行配置
    case configPositioningPayload = 257
    /// 配置震动检测包上行配置
    case configShockPayload = 258
    /// 配置闲置检测包上行配置
    case configManDownDetectionPayload = 259
    /// 配置GPS极限定位包上行配置
    case configGPSLimitPayload = 260

    // MARK: - 辅助功能配置
    /// 配置下行请求定位策略
    case configDownlinkPositioningStrategyy = 261
    /// 配置震动检测使能
    case configShockDetectionStatus = 262
    /// 配置震动检测阈值
    case configShockThresholds = 263
    /// 配置震动上发间隔
    case configShockDetectionReportInterval = 264
    /// 配置震动次数判断间隔
    case configShockTimeout = 265
    /// 配置闲置功能使能
    case configManDownDetectionStatus = 266
    /// 配置闲置超时时间
    case configIdleDetectionTimeout = 267
    /// 闲置状态清除
    case configIdleStutasReset = 268

    // MARK: - 定位参数配置
    /// 配置离线定位功能开关状态
    case configOfflineFix = 269
    /// 配置GPS极限上传开关
    case configGpsLimitUploadStatus = 270
    /// 配置室外蓝牙定位上报间隔
    case configOutdoorBLEReportInterval = 271
    /// 配置室外GPS定位上报间隔
    case configOutdoorGPSReportInterval = 272
    /// 配置蓝牙定位机制
    case configBluetoothFixMechanism = 273
    /// 配置蓝牙定位超时时间
    case configBlePositioningTimeout = 274
    /// 配置蓝牙定位mac数量
    case configBlePositioningNumberOfMac = 275
    /// 配置蓝牙beacon电压上报开关
    case configBeaconVoltageReportInBleFixStatus = 276
    /// 配置GPS定位超时时间
    case configGPSFixPositioningTimeout = 277
    /// 配置GPS定位PDOP
    case configGPSFixPDOP = 278

    // MARK: - 存储数据协议
    /// 读取多少天本地存储的数据
    case readNumberOfDaysStoredData = 279
    /// 清除存储的所有数据
    case clearAllDatas = 280
    /// 暂停/恢复数据传输
    case pauseSendLocalData = 281
}
