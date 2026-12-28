//
//  MKMUSwiftIndicatorSettingsController.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import UIKit
import SnapKit

import MKBaseSwiftModule
import MKSwiftCustomUI

public class MKMUSwiftIndicatorSettingsController: MKSwiftBaseViewController {

    public var pageProtocol: MKMUSwiftIndicatorSettingsPageProtocol = MKMUSwiftIndicatorSettingsModel()

    private lazy var tableView: MKSwiftBaseTableView = {
        let tableView = MKSwiftBaseTableView(frame: .zero, style: .plain)
        tableView.backgroundColor = MKColor.rgb(242, 242, 242)
        tableView.delegate = self
        tableView.dataSource = self
        return tableView
    }()

    private var section0List: [MKSwiftTextSwitchCellModel] = []

    private var section1List: [MKSwiftTextSwitchCellModel] = []

    private var headerList: [MKSwiftTableSectionLineHeaderModel] = []

    public override func viewDidLoad() {
        super.viewDidLoad()
        loadSubViews()
        readDataFromDevice()
    }

    // MARK: - super method

    public override func rightButtonMethod() {
        configDataToDevice()
    }

    // MARK: - interface

    private func readDataFromDevice() {
        MKSwiftHudManager.shared.showHUD(with: "Reading...", in: view, isPenetration: false)
        pageProtocol.readData(sucBlock: { [weak self] in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.loadSectionDatas()
        }, failedBlock: { [weak self] error in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast(error.userInfo["errorInfo"] as? String ?? "")
        })
    }

    private func configDataToDevice() {
        MKSwiftHudManager.shared.showHUD(with: "Config...", in: view, isPenetration: false)
        pageProtocol.configData(sucBlock: { [weak self] in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast("Success")
        }, failedBlock: { [weak self] error in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast(error.userInfo["errorInfo"] as? String ?? "")
        })
    }

    // MARK: - loadSectionDatas

    private func loadSectionDatas() {
        loadSection0Datas()
        loadSection1Datas()

        for _ in 0..<2 {
            let headerModel = MKSwiftTableSectionLineHeaderModel()
            headerList.append(headerModel)
        }

        tableView.reloadData()
    }

    private func loadSection0Datas() {
        let cellModel1 = MKSwiftTextSwitchCellModel()
        cellModel1.index = 0
        cellModel1.msg = "Low-power"
        cellModel1.isOn = pageProtocol.lowPower
        section0List.append(cellModel1)

        let cellModel2 = MKSwiftTextSwitchCellModel()
        cellModel2.index = 1
        cellModel2.msg = "Network Check"
        cellModel2.isOn = pageProtocol.networkCheck
        section0List.append(cellModel2)

        let cellModel3 = MKSwiftTextSwitchCellModel()
        cellModel3.index = 2
        cellModel3.msg = "Bluetooth Broadcast"
        cellModel3.isOn = pageProtocol.broadcast
        section0List.append(cellModel3)
    }

    private func loadSection1Datas() {
        let cellModel1 = MKSwiftTextSwitchCellModel()
        cellModel1.index = 3
        cellModel1.msg = "In Fix"
        cellModel1.isOn = pageProtocol.inFix
        section1List.append(cellModel1)

        let cellModel2 = MKSwiftTextSwitchCellModel()
        cellModel2.index = 4
        cellModel2.msg = "Fix Successful"
        cellModel2.isOn = pageProtocol.fixSuccessful
        section1List.append(cellModel2)

        let cellModel3 = MKSwiftTextSwitchCellModel()
        cellModel3.index = 5
        cellModel3.msg = "Fail To Fix"
        cellModel3.isOn = pageProtocol.failToFix
        section1List.append(cellModel3)
    }

    // MARK: - UI

    private func loadSubViews() {
        defaultTitle = "Indicator Settings"
        rightButton.setImage(MKMUSwiftResource.icon(name: "mu_slotSaveIcon"), for: .normal)
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.left.right.equalTo(0)
            make.top.equalTo(view).offset(MKLayout.topBarHeight)
            make.bottom.equalTo(view).offset(-MKLayout.safeAreaBottom)
        }
    }

    // MARK: - Private method

    private func listForSection(_ section: Int) -> [MKSwiftTextSwitchCellModel] {
        if section == 0 {
            return section0List
        }
        if section == 1 {
            return section1List
        }

        return []
    }
}

// MARK: - UITableViewDelegate
extension MKMUSwiftIndicatorSettingsController: UITableViewDelegate {

    public func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        44
    }

    public func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        10
    }

    public func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        let headerView = MKSwiftTableSectionLineHeader.dequeueHeader(with: tableView)
        headerView.headerModel = headerList[section]
        return headerView
    }
}

// MARK: - UITableViewDataSource
extension MKMUSwiftIndicatorSettingsController: UITableViewDataSource {

    public func numberOfSections(in tableView: UITableView) -> Int {
        headerList.count
    }

    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        listForSection(section).count
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cellModel = listForSection(indexPath.section)[indexPath.row]
        let cell = MKSwiftTextSwitchCell.initCellWithTableView(tableView)
        cell.dataModel = cellModel
        cell.delegate = self
        return cell
    }
}

// MARK: - MKSwiftTextSwitchCellDelegate
/// 开关状态发生改变了
/// - Parameters:
///   - isOn: 当前开关状态
///   - index: 当前 cell 所在的 index
extension MKMUSwiftIndicatorSettingsController: MKSwiftTextSwitchCellDelegate {

    public func MKSwiftTextSwitchCellStatusChanged(isOn: Bool, index: Int) {
        if index == 0 {
            //Low-power
            pageProtocol.lowPower = isOn
            section0List[0].isOn = isOn
            return
        }
        if index == 1 {
            //Network Check
            pageProtocol.networkCheck = isOn
            section0List[1].isOn = isOn
            return
        }
        if index == 2 {
            //Bluetooth Broadcast
            pageProtocol.broadcast = isOn
            section0List[2].isOn = isOn
            return
        }
        if index == 3 {
            //In Fix
            pageProtocol.inFix = isOn
            section1List[0].isOn = isOn
            return
        }
        if index == 4 {
            //Fix Successful
            pageProtocol.fixSuccessful = isOn
            section1List[1].isOn = isOn
            return
        }
        if index == 5 {
            //Fail To Fix
            pageProtocol.failToFix = isOn
            section1List[2].isOn = isOn
            return
        }
    }
}
