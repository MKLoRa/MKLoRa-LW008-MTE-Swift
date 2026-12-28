//
//  MKMUSwiftBatteryInfoCell.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import UIKit
import SnapKit

import MKBaseSwiftModule
import MKSwiftCustomUI

// MARK: - Model

public class MKMUSwiftBatteryInfoCellModel {

    public var msg: String = ""

    /// 设备工作时间 (Unit: s)
    public var workTimes: String = ""

    /// 蓝牙广播次数
    public var advCount: String = ""

    /// 三轴传感器唤醒时间 (Unit: s)
    public var axisWakeupTimes: String = ""

    /// 蓝牙定位时间 (Unit: s)
    public var blePositionTimes: String = ""

    /// GPS定位时间 (Unit: s)
    public var gpsPositionTimes: String = ""

    /// LoRaWAN发送次数
    public var loraSendCount: String = ""

    /// LoRaWAN发送接收功耗 (Unit: mAS)
    public var loraPowerConsumption: String = ""

    /// 电池总消耗 (Unit: 0.001mAH)
    public var batteryPower: String = ""

    public init() {}

    /// 对齐 OC `mk_modelSetWithJSON:`，字段与 OC `0101/0102/0103` 解析结果一一对应
    public func setValuesWithJSON(_ json: [String: Any]) {
        workTimes = MKValid.safeString(json["workTimes"])
        advCount = MKValid.safeString(json["advCount"])
        axisWakeupTimes = MKValid.safeString(json["axisWakeupTimes"])
        blePositionTimes = MKValid.safeString(json["blePostionTimes"])
        gpsPositionTimes = MKValid.safeString(json["gpsPostionTimes"])
        loraSendCount = MKValid.safeString(json["loraSendCount"])
        loraPowerConsumption = MKValid.safeString(json["loraPowerConsumption"])
        batteryPower = MKValid.safeString(json["batteryPower"])
    }
}

// MARK: - Cell

public class MKMUSwiftBatteryInfoCell: MKSwiftBaseCell {

    public var dataModel: MKMUSwiftBatteryInfoCellModel? {
        didSet {
            updateContent()
        }
    }

    // MARK: - Class Methods

    public class func initCellWithTableView(_ tableView: UITableView) -> MKMUSwiftBatteryInfoCell {
        let identifier = "MKMUSwiftBatteryInfoCellIdenty"

        if let cell = tableView.dequeueReusableCell(withIdentifier: identifier) as? MKMUSwiftBatteryInfoCell {

            return cell

        }

        return MKMUSwiftBatteryInfoCell(style: .default, reuseIdentifier: identifier)
    }

    // MARK: - Initialization

    public override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        contentView.addSubview(msgLabel)
        contentView.addSubview(workTimeLabel)
        contentView.addSubview(advCountLabel)
        contentView.addSubview(axisPostionLabel)
        contentView.addSubview(blePostionLabel)
        contentView.addSubview(gpsPostionLabel)
        contentView.addSubview(loraSendCountLabel)
        contentView.addSubview(loraPowerLabel)
        contentView.addSubview(batteryPowerLabel)
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }

    // MARK: - Layout

    public override func layoutSubviews() {
        super.layoutSubviews()

        msgLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalToSuperview().offset(10)
            make.height.equalTo(MKFont.font(15).lineHeight)
        }

        workTimeLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(msgLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        advCountLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(workTimeLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        axisPostionLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(advCountLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        blePostionLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(axisPostionLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        gpsPostionLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(blePostionLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        loraSendCountLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(gpsPostionLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        loraPowerLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(loraSendCountLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }

        batteryPowerLabel.snp.remakeConstraints { make in
            make.left.equalToSuperview().offset(15)
            make.right.equalToSuperview().offset(-15)
            make.top.equalTo(loraPowerLabel.snp.bottom).offset(10)
            make.height.equalTo(MKFont.font(13).lineHeight)
        }
    }

    // MARK: - Private method

    private func updateContent() {
        guard let dataModel = dataModel else { return }

        msgLabel.text = MKValid.safeString(dataModel.msg)
        workTimeLabel.text = MKValid.safeString(dataModel.workTimes) + " s"
        advCountLabel.text = MKValid.safeString(dataModel.advCount) + " times"
        axisPostionLabel.text = MKValid.safeString(dataModel.axisWakeupTimes) + "s"
        blePostionLabel.text = MKValid.safeString(dataModel.blePositionTimes) + "s"
        gpsPostionLabel.text = MKValid.safeString(dataModel.gpsPositionTimes) + "s"
        loraSendCountLabel.text = MKValid.safeString(dataModel.loraSendCount) + " times"
        loraPowerLabel.text = MKValid.safeString(dataModel.loraPowerConsumption) + " mAS"
        batteryPowerLabel.text = String(format: "%.3f %@",
                                        Double(Int(dataModel.batteryPower) ?? 0) * 0.001,
                                        "mAH")

        setNeedsLayout()
    }

    // MARK: - UI Components

    private lazy var msgLabel: UILabel = {
        let label = UILabel()
        label.textColor = MKColor.defaultText
        label.textAlignment = .left
        label.font = MKFont.font(15)
        return label
    }()

    private lazy var workTimeLabel = fetchValueLabel()

    private lazy var advCountLabel = fetchValueLabel()

    private lazy var axisPostionLabel = fetchValueLabel()

    private lazy var blePostionLabel = fetchValueLabel()

    private lazy var gpsPostionLabel = fetchValueLabel()

    private lazy var loraSendCountLabel = fetchValueLabel()

    private lazy var loraPowerLabel = fetchValueLabel()

    private lazy var batteryPowerLabel = fetchValueLabel()

    private func fetchValueLabel() -> UILabel {
        let label = UILabel()
        label.textColor = MKColor.defaultText
        label.textAlignment = .left
        label.font = MKFont.font(13)
        return label
    }
}
