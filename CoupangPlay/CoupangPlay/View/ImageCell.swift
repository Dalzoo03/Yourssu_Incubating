// Section Item에 들어갈 Cell
import UIKit
import SnapKit

final class ImageCell: UICollectionViewCell {
    
    static let id = "ImageCell" // register 할때 + ReusableCell 할때
    
    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        return imageView
    }()

    // Big 배너 하단 그라데이션 효과
    private let gradientLayer: CAGradientLayer = {
        let gl = CAGradientLayer()
        gl.colors = [
            UIColor.clear.cgColor,
            UIColor.black.withAlphaComponent(0.8).cgColor,
            UIColor.black.cgColor
        ]
        gl.locations = [0.57, 0.87, 1]
        gl.startPoint = .init(x: 0.5, y: 0)
        gl.endPoint = .init(x: 0.5, y: 1)
        gl.isHidden = true // Big일때만 키기 위함
        return gl
    }()
    
    // 예매하기 버튼 (이미지로 구현)
    private let reserveImageView: UIImageView = {
        let iv = UIImageView()
        iv.image = UIImage(named: "reserveButton")
        iv.contentMode = .scaleAspectFit
        iv.clipsToBounds = true
        iv.isHidden = true // Big 때만 키기 위함
        return iv
    }()
    
    //  각종 Badge Label
    private let badgeImageView: UIImageView = {
        let iv = UIImageView()
        iv.contentMode = .scaleAspectFit
        iv.isHidden = true
        return iv
    }()

    override init(frame: CGRect) {
        super.init(frame: frame)

        contentView.addSubview(imageView)
        imageView.snp.makeConstraints {
            $0.edges.equalToSuperview()
        }
        
        contentView.addSubview(badgeImageView)
        badgeImageView.snp.makeConstraints {
            $0.top.leading.equalTo(imageView)
        }
        
        imageView.layer.addSublayer(gradientLayer)

        contentView.addSubview(reserveImageView)
        reserveImageView.snp.makeConstraints {
            $0.leading.equalToSuperview().offset(16)
            $0.trailing.equalToSuperview().offset(-16)
            $0.bottom.equalToSuperview().offset(-15)
            $0.height.equalTo(50)
        }
    }
    
    // gradientLayer는 layer라서 크기를 자동으로 안해줘서 셀 크기마다 다르니까 셀 크기 전체로 맞추는 layout 함수 오버라이딩
    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = contentView.bounds
        
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // Controller에서 데이터를 받아서 Cell을 완성
    func configure(imageName: String, conerRadius: CGFloat = 6, badge: String? = nil, isBigBanner: Bool = false){
        imageView.image = UIImage(named: imageName)
        imageView.layer.cornerRadius = conerRadius
        
        gradientLayer.isHidden = !isBigBanner
        reserveImageView.isHidden = !isBigBanner
        
        badgeImageView.clipsToBounds = true
        badgeImageView.layer.cornerRadius = conerRadius
        badgeImageView.layer.maskedCorners = [.layerMinXMinYCorner] // badge의 왼쪽 모서리 상단은 기존 Cell 곡률에 맞게
        if let badge = badge { // badge 이름이 들어왔는지 아닌지
            badgeImageView.image = UIImage(named: badge)
            badgeImageView.isHidden = false
        } else {
            badgeImageView.isHidden = true
        }
    }
}
