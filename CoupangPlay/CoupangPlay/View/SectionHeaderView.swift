// Section 제목 
import UIKit
import SnapKit

final class SectionHeaderView : UICollectionReusableView { // ReusableView가 보조(헤더/푸터)에 쓰이는 타입임
    
    static let id = "SectionHeaderView" // register 할때 쓸 이름표?
    
    private let titleLabel: UILabel = { // 탭 동작 없는 Label로 구현
        let label = UILabel()
        label.font = UIFont(name: "Pretendard-Bold", size: 18)
        label.textColor = .white
        return label
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubview(titleLabel)
        titleLabel.snp.makeConstraints {
            $0.leading.equalToSuperview().offset(0)
            $0.centerY.equalToSuperview()
        }
    }
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configure(title: String) { // configure로 Controller에서 제목 받아오기
        self.titleLabel.text = title
    }
    
}

