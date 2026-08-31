//
//  HomeViewController.swift
//  HBus
//
//  Created by 황문주 on 7/3/26.
//

import UIKit
import SnapKit

class HomeViewController: UIViewController {
    
    private let vm = HomeViewModel()
    
    // 탭
    private lazy var busStopControl: UISegmentedControl = {
        let control = UISegmentedControl(items: MyBusConfig.busStopTabs)
        control.selectedSegmentIndex = 0
        control.addTarget(self, action: #selector(stopChanged), for: .valueChanged)
        return control
    }()
    
    private lazy var tableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .plain)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.separatorStyle = .none
        tableView.rowHeight = 100
        tableView.register(BusCardCell.self, forCellReuseIdentifier: BusCardCell.cellID)
        tableView.tableFooterView = statusBar
        
        // 당겨서 새로 고침
        let rc = UIRefreshControl()
        rc.addTarget(self, action: #selector(pullToRefresh), for: .valueChanged)
        tableView.refreshControl = rc
        
        return tableView
    }()
    
    private lazy var statusLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 11)
        label.textColor = .systemGray
        label.numberOfLines = 2
        return label
    }()
    
    private lazy var statusBar: UIView = {
        let container = UIView(frame: CGRect(x: 0, y: 0, width: 0, height: 48))
        container.addSubview(statusLabel)
        statusLabel.frame = container.bounds
        statusLabel.autoresizingMask = [.flexibleWidth, .flexibleHeight]
        return container
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "H-Bus"
        
        view.addSubview(busStopControl)
        view.addSubview(tableView)
        
        busStopControl.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(8)
            make.leading.trailing.equalToSuperview().inset(16)
        }
        tableView.snp.makeConstraints { make in
            make.top.equalTo(busStopControl.snp.bottom).offset(8)
            make.leading.trailing.bottom.equalToSuperview()
        }
        
        bindViewModel()
        vm.refresh()
    }
    
    private func bindViewModel() {
        vm.onLoading = { [weak self] in
            self?.statusLabel.text = "    불러오는 중…"
        }
        vm.onUpdate = { [weak self] in
            guard let self else { return }
            self.tableView.reloadData()
            self.tableView.refreshControl?.endRefreshing()
            if self.vm.isTimetableTab {
                self.statusLabel.text = "    시간표 기준 예상 · 카드를 누르면 전체 시간표"
            } else if let t = self.vm.lastUpdated {
                let f = DateFormatter(); f.dateFormat = "HH:mm:ss"
                self.statusLabel.text = "    실시간 업데이트 \(f.string(from: t))"
            }
        }
    }

    @objc private func pullToRefresh() {
        vm.refresh()
    }

    @objc private func stopChanged() {
        vm.selectedStopIndex = busStopControl.selectedSegmentIndex
        vm.refresh()
    }
}
extension HomeViewController: UITableViewDataSource, UITableViewDelegate {

    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        vm.statuses.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: BusCardCell.cellID, for: indexPath) as! BusCardCell
        cell.configure(vm.statuses[indexPath.row]) // ViewModel에서 만든 Statueses 넘겨주기
        return cell
    }

    // 카드 탭 -> 전체 시간표로 이동
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let status = vm.statuses[indexPath.row]
        let vc = TimeTableViewController(routeName: status.route, timetableKey: status.timetableKey)
        navigationController?.pushViewController(vc, animated: true)
    }
}
