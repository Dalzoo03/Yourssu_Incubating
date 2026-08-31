//
//  TimeTableViewController.swift
//  HBus
//
//  Created by 황문주 on 7/3/26.
//

import UIKit
import SnapKit

class TimeTableViewController: UIViewController {
    
    private let routeName: String
    private let timetableKey: String
    private var times: [Int] = []
    private var nextMinutes: Int?
    
    private lazy var headerLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 14, weight: .semibold)
        label.textColor = .secondaryLabel
        label.textAlignment = .center
        label.numberOfLines = 2
        if Timetable.isWeekend(Date()) == true {
            label.text = "주말·공휴일 시간표 (힐스테이트2단지 기준)"
        } else {
            label.text = "평일 시간표 (힐스테이트2단지 기준)"
        }
        return label
    }()
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = 8
        layout.minimumLineSpacing = 8
        layout.sectionInset = UIEdgeInsets(top: 12, left: 16, bottom: 24, right: 16)
        let cv = UICollectionView(frame: .zero, collectionViewLayout: layout)
        cv.backgroundColor = .clear
        cv.dataSource = self
        cv.delegate = self
        cv.register(TimeCell.self, forCellWithReuseIdentifier: TimeCell.id)
        return cv
    }()
    
    init(routeName: String, timetableKey: String) {
        self.routeName = routeName
        self.timetableKey = timetableKey
        super.init(nibName: nil, bundle: nil)
    }
    required init?(coder: NSCoder) { fatalError() }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        title = "\(routeName)번 시간표"

        times = Timetable.schedule(routeName: timetableKey)
        nextMinutes = Timetable.nextDepartureMinutes(routeName: timetableKey)
        
        view.addSubview(headerLabel)
        view.addSubview(collectionView)

        headerLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide).offset(10)
            make.leading.trailing.equalToSuperview().inset(16)
        }
        collectionView.snp.makeConstraints { make in
            make.top.equalTo(headerLabel.snp.bottom).offset(10)
            make.leading.trailing.bottom.equalToSuperview()
        }
        
        guard let next = nextMinutes, let idx = times.firstIndex(of: next) else { return }
        DispatchQueue.main.async {
            self.collectionView.scrollToItem(at: IndexPath(item: idx, section: 0),
                                             at: .centeredVertically, animated: false)
        }
    }
}

extension TimeTableViewController: UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {

    func collectionView(_ cv: UICollectionView, numberOfItemsInSection s: Int) -> Int { times.count }

    func collectionView(_ cv: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = cv.dequeueReusableCell(withReuseIdentifier: TimeCell.id, for: indexPath) as! TimeCell
        let m = times[indexPath.item]
        let isNext = (m == nextMinutes)
        let isPast = nextMinutes != nil && m < nextMinutes!
        cell.configure(text: Timetable.clockString(m), isNext: isNext, isPast: isPast)
        return cell
    }

    func collectionView(_ cv: UICollectionView, layout: UICollectionViewLayout,
                        sizeForItemAt indexPath: IndexPath) -> CGSize {
        let columns: CGFloat = 4, spacing: CGFloat = 8, inset: CGFloat = 16
        let width = (cv.bounds.width - inset * 2 - spacing * (columns - 1)) / columns
        return CGSize(width: floor(width), height: 44)
    }
}

private final class TimeCell: UICollectionViewCell {
    static let id = "TimeCell"

    private lazy var label: UILabel = {
        let l = UILabel()
        l.font = .monospacedDigitSystemFont(ofSize: 16, weight: .medium)
        l.textAlignment = .center
        return l
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.layer.cornerRadius = 10
        contentView.addSubview(label)
        label.snp.makeConstraints { $0.center.equalToSuperview() }
    }
    required init?(coder: NSCoder) { fatalError() }

    func configure(text: String, isNext: Bool, isPast: Bool) {
        label.text = text
        if isNext {
            contentView.backgroundColor = .systemBlue
            label.textColor = .white
            label.font = .monospacedDigitSystemFont(ofSize: 16, weight: .bold)
        } else {
            contentView.backgroundColor = .secondarySystemBackground
            label.textColor = isPast ? .tertiaryLabel : .label
            label.font = .monospacedDigitSystemFont(ofSize: 16, weight: .medium)
        }
    }
}

