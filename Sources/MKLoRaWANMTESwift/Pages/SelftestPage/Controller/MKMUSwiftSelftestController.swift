//
//  MKMUSwiftSelftestController.swift
//  MKLoRaWANMTESwift
//
//  Created by aa on 2026/12/18.
//

import UIKit
import SnapKit

import MKBaseSwiftModule
import MKSwiftCustomUI

/// Selftest 页（对应 OC `MKMUSelftestController`）
public class MKMUSwiftSelftestController: MKSwiftBaseViewController {

    private lazy var dataModel: MKMUSwiftSelftestModel = MKMUSwiftSelftestModel()

    private lazy var tableView: MKSwiftBaseTableView = {
        let tableView = MKSwiftBaseTableView(frame: .zero, style: .plain)
        tableView.delegate = self
        tableView.dataSource = self
        return tableView
    }()

    private var section0List: [MKMUSwiftSelftestCellModel] = []

    private var section1List: [MKMUSwiftPCBAStatusCellModel] = []

    private var headerList: [MKSwiftTableSectionLineHeaderModel] = []

    public override func viewDidLoad() {
        super.viewDidLoad()
        loadSubViews()
        readDataFromDevice()
    }

    // MARK: - interface

    private func readDataFromDevice() {
        MKSwiftHudManager.shared.showHUD(with: "Reading...", in: view, isPenetration: false)
        dataModel.readData(sucBlock: { [weak self] in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.loadSectionDatas()
        }, failedBlock: { [weak self] error in
            guard let self = self else { return }
            MKSwiftHudManager.shared.hide()
            self.view.showCentralToast(error.userInfo["errorInfo"] as? String ?? "")
        })
    }

    // MARK: - loadSections

    private func loadSectionDatas() {
        loadSection0Datas()
        loadSection1Datas()

        for _ in 0 ..< 2 {
            headerList.append(MKSwiftTableSectionLineHeaderModel())
        }

        tableView.reloadData()
    }

    private func loadSection0Datas() {
        let cellModel = MKMUSwiftSelftestCellModel()
        if (Int(dataModel.gps) ?? 0) == 0, (Int(dataModel.acceData) ?? 0) == 0, (Int(dataModel.flash) ?? 0) == 0 {
            cellModel.value0 = "0"
        }
        cellModel.value1 = ((Int(dataModel.flash) ?? 0) == 1 ? "1" : "")
        cellModel.value2 = ((Int(dataModel.acceData) ?? 0) == 1 ? "2" : "")
        cellModel.value3 = ((Int(dataModel.gps) ?? 0) == 1 ? "3" : "")

        section0List.append(cellModel)
    }

    private func loadSection1Datas() {
        let cellModel = MKMUSwiftPCBAStatusCellModel()
        cellModel.value0 = ((Int(dataModel.pcbaStatus) ?? 0) == 0 ? "0" : "")
        cellModel.value1 = ((Int(dataModel.pcbaStatus) ?? 0) == 1 ? "1" : "")
        cellModel.value2 = ((Int(dataModel.pcbaStatus) ?? 0) == 2 ? "2" : "")
        section1List.append(cellModel)
    }

    // MARK: - UI

    private func loadSubViews() {
        defaultTitle = "Selftest Interface"
        view.addSubview(tableView)
        tableView.snp.makeConstraints { make in
            make.left.right.equalTo(0)
            make.top.equalTo(view).offset(MKLayout.topBarHeight)
            make.bottom.equalTo(view).offset(-MKLayout.safeAreaBottom)
        }
    }
}

// MARK: - UITableViewDelegate
extension MKMUSwiftSelftestController: UITableViewDelegate {

    public func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        if indexPath.section == 0 {
            return 60
        }
        return 44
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
extension MKMUSwiftSelftestController: UITableViewDataSource {

    public func numberOfSections(in tableView: UITableView) -> Int {
        headerList.count
    }

    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        if section == 0 {
            return section0List.count
        }
        if section == 1 {
            return section1List.count
        }
        return 0
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if indexPath.section == 0 {
            let cell = MKMUSwiftSelftestCell.initCellWithTableView(tableView)
            cell.dataModel = section0List[indexPath.row]
            return cell
        }
        let cell = MKMUSwiftPCBAStatusCell.initCellWithTableView(tableView)
        cell.dataModel = section1List[indexPath.row]
        return cell
    }
}
