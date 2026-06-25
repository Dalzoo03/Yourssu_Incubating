// 상단 헤더 View
import UIKit
import SnapKit

final class TopHeaderView: UIView {
    
    // 쿠팡 로고
    private let logoImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(named: "logo")
        iv.contentMode = .scaleAspectFit
        return iv
    }()
    
    // 우측 카테고리 글자
    private let categoryLabel: UILabel = {
        let label = UILabel()
        label.text = "카테고리"
        label.textColor = .white
        label.font = UIFont(name: "Pretendard-Bold", size: 12)
        return label
    }()
    
    // 아래 방향 기호
    private let chevronImageView: UIImageView = {
        let iv = UIImageView(image: UIImage(systemName: "chevron.down"))
        iv.tintColor = .white
        iv.contentMode = .scaleAspectFit
        return iv
    }()
    
    // 카테고리 + 기호 스택View로 합치기
    private lazy var categoryStack: UIStackView = {
        let stack = UIStackView(arrangedSubviews: [categoryLabel, chevronImageView])
        stack.axis = .horizontal
        stack.spacing = 2.5
        stack.alignment = .center
        return stack
    }()
    
    private let categoryBar: UIStackView = {
        let titles = ["TV", "영화", "스포츠", "스토어", "키즈", "라이브"]
        let labels = titles.map { title -> UILabel in // map은 이제 배열 각 요소를 수정해서 새 배열로 만드는 방식
            let label = UILabel()
            label.text = title
            label.font = UIFont(name: "Pretendard-Bold", size: 16)
            label.textColor = .white
            return label
        }
        let stack = UIStackView(arrangedSubviews: labels)
        stack.axis = .horizontal
        stack.spacing = 21
        stack.alignment = .center
        return stack
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = .black
        
        addSubview(logoImageView)
        addSubview(categoryStack)
        addSubview(categoryBar)
        
        logoImageView.snp.makeConstraints {
            $0.top.equalToSuperview().offset(26)
            $0.leading.equalToSuperview().offset(15.5)
            $0.width.equalTo(147)
            $0.height.equalTo(24)
        }
        
        categoryStack.snp.makeConstraints {
            $0.top.equalToSuperview().offset(27.5)
            $0.trailing.equalToSuperview().offset(-31.5)
            
        }
    
        categoryBar.snp.makeConstraints {
            $0.top.equalTo(logoImageView.snp.bottom).offset(17)
            $0.leading.equalToSuperview().offset(44)
            $0.trailing.equalToSuperview().offset(-40) // -44가 맞는데 44로 하면 짤림...
            $0.bottom.equalToSuperview().offset(-12)
        }
    }
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
