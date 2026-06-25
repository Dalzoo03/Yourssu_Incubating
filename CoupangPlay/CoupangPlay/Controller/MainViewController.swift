import UIKit
import SnapKit

class MainViewController: UIViewController {
    
    // 데이터 불러오기
    private let sections = MockSectionData.allData
    // View 불러오기
    private lazy var mainView = MainView(sections: sections)
    
    // 스크롤 이벤트 처리 변수
    private var lastOffset: CGFloat = 0
    private var isHeaderHidden: Bool = false
    
    override func loadView() {
        // 현재 View에 대입
        view = mainView
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        mainView.collectionView.dataSource = self
        mainView.collectionView.delegate = self
    }
}

// DataSource 설정
extension MainViewController : UICollectionViewDataSource {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return sections.count
    }
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return sections[section].items.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: ImageCell.id, for: indexPath) as! ImageCell
        let content = sections[indexPath.section].items[indexPath.item]
        let radius: CGFloat
        var isBig: Bool = false
        
        switch sections[indexPath.section].type {
        case .Big: radius = 10; isBig = true
        case .Medium: radius = 7
        case .Small: radius = 7
        case .Advertiesment: radius = 5
        }

        cell.configure(imageName: content.imageName, conerRadius: radius, badge: content.badge, isBigBanner: isBig)
        return cell
    }

    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        let header = collectionView.dequeueReusableSupplementaryView(ofKind: kind, withReuseIdentifier: SectionHeaderView.id, for: indexPath) as! SectionHeaderView
        header.configure(title: sections[indexPath.section].title ?? "")
        return header
    }
}

extension MainViewController : UICollectionViewDelegate {
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        let currentY: CGFloat = scrollView.contentOffset.y
        
        if currentY <= 0 {
            setHeaderHidden(false)
        } else if currentY > lastOffset{
            setHeaderHidden(true)
        } else if currentY < lastOffset {
            setHeaderHidden(false)
        }
        lastOffset = currentY
    }
    
    private func setHeaderHidden(_ hidden: Bool) {
        if isHeaderHidden == hidden { return } // 같은상태면 함수 종료
        isHeaderHidden = hidden

        let header = mainView.topHeader
        UIView.animate(withDuration: 0.25) { // 부드러운 효과 적용
            if hidden {
                header.alpha = 0 // 숨기면 투명해짐
                header.transform = CGAffineTransform(translationX: 0, y: -header.frame.height) // 숨겼으니까 위로 밀어올리기
            } else {
                header.alpha = 1 // 다시 불투명해짐
                header.transform = .identity // 다시 제자리로
            }
        }
    }
}
    
    
    
    
    

