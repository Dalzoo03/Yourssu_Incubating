//
//  BusCardCell.swift
//  HBus
//
//  Created by 황문주 on 7/3/26.
//
import UIKit
import SnapKit

final class BusCardCell: UITableViewCell {

    static let cellID = "BusCardCell"

    private lazy var card: UIView = {
        let v = UIView()
        v.backgroundColor = .secondarySystemBackground
        v.layer.cornerRadius = 16
        return v
    }()

    private lazy var badge: PaddedLabel = {
        let label = PaddedLabel()
        label.textColor = .white
        label.font = .systemFont(ofSize: 18, weight: .heavy)
        label.textAlignment = .center
        label.layer.cornerRadius = 10
        label.layer.masksToBounds = true
        return label
    }()

    private lazy var primaryLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 20, weight: .bold)
        label.adjustsFontSizeToFitWidth = true
        label.minimumScaleFactor = 0.7
        return label
    }()


    private lazy var destLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 13, weight: .medium)
        label.textColor = .label
        return label
    }()

    private lazy var subLabel: UILabel = {
        let label = UILabel()
        label.font = .systemFont(ofSize: 12)
        label.textColor = .secondaryLabel
        return label
    }()

    private lazy var chevron: UIImageView = {
        let iv = UIImageView(image: UIImage(systemName: "chevron.right"))
        iv.tintColor = .tertiaryLabel
        return iv
    }()

    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        selectionStyle = .none
        backgroundColor = .clear
        
        contentView.addSubview(card)
        [badge, primaryLabel, destLabel, subLabel, chevron].forEach { card.addSubview($0) }

        card.snp.makeConstraints { make in
            make.top.bottom.equalToSuperview().inset(6)
            make.leading.trailing.equalToSuperview().inset(16)
        }
        badge.snp.makeConstraints { make in
            make.leading.equalToSuperview().offset(14)
            make.centerY.equalToSuperview()
            make.height.equalTo(44)
            make.width.greaterThanOrEqualTo(58)
        }
        chevron.snp.makeConstraints { make in
            make.trailing.equalToSuperview().offset(-14)
            make.centerY.equalToSuperview()
        }
        primaryLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(14)
            make.leading.equalTo(badge.snp.trailing).offset(14)
        }
        destLabel.snp.makeConstraints { make in
            make.top.equalTo(primaryLabel.snp.bottom).offset(3)
            make.leading.equalTo(badge.snp.trailing).offset(14)
            make.trailing.lessThanOrEqualTo(chevron.snp.leading).offset(-8)
        }
        subLabel.snp.makeConstraints { make in
            make.top.equalTo(destLabel.snp.bottom).offset(2)
            make.leading.equalTo(badge.snp.trailing).offset(14)
            make.trailing.lessThanOrEqualTo(chevron.snp.leading).offset(-8)
            make.bottom.equalToSuperview().offset(-14)
        }
    }
    required init?(coder: NSCoder) { fatalError() }

    // Viewmodel에서 만든 status 사용 여기선 s로
    func configure(_ s: BusStatus) {
        badge.text = s.route
        badge.backgroundColor = (s.route == "70C") ? .systemOrange : .systemGreen
        primaryLabel.text = s.primary
        destLabel.text = " \(s.stopLabel) 도착 기준"
        subLabel.text = s.secondary
    }
}

final class PaddedLabel: UILabel {
    override var intrinsicContentSize: CGSize {
        let s = super.intrinsicContentSize
        return CGSize(width: s.width + 22, height: s.height)
    }
}
