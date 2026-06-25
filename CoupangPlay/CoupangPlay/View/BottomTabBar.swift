import UIKit
import SnapKit

final class BottomTabBar: UIView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor(red: 15/255, green: 16/255, blue: 19/255, alpha: 1)
        setupTabs()
    }
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    private func setupTabs() {
        let tabs: [(String, String)] = [
            ("Home", "홈"),
            ("Union1", "공개 예정"),
            ("Vector", "검색"),
            ("Union", "프로필")
        ]
        
        // 메인 스택을 수평으로 생성
        let mainStack = UIStackView()
        mainStack.axis = .horizontal
        mainStack.distribution = .equalSpacing
        mainStack.alignment = .top
        
        // 아이콘 한 개씩 총 4개 생성
        for tab in tabs {
            let imageView = UIImageView(image: UIImage(named: tab.0)) // 튜플 첫번째 값
            imageView.tintColor = .white
            imageView.contentMode = .scaleAspectFit
            imageView.snp.makeConstraints {
                $0.width.height.equalTo(24)
            }
            
            let label = UILabel()
            label.textColor = .white
            label.font = UIFont(name: "Pretendard-Bold", size: 10)
            label.textAlignment = .center
            label.text = tab.1 // 튜플 두번째 값
            
            let tabStack = UIStackView(arrangedSubviews: [imageView, label])
            tabStack.axis = .vertical // 수직으로 배치
            tabStack.spacing = 3
            tabStack.alignment = .center
            
            mainStack.addArrangedSubview(tabStack) // 메인 스택에 하나씩 추가
        }
        
        
        addSubview(mainStack)
        mainStack.snp.makeConstraints {
            $0.top.equalToSuperview().offset(10)
            $0.leading.equalToSuperview().offset(37)
            $0.trailing.equalToSuperview().offset(-37)
        }
    }
}
