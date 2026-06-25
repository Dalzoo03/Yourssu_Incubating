// View 전체를 조립
import UIKit
import SnapKit

final class MainView: UIView {
    
    let collectionView = UICollectionView(frame: .zero, collectionViewLayout: UICollectionViewFlowLayout()) // 일단 빈껍데기
    let topHeader = TopHeaderView()
    let bottomTabBar = BottomTabBar()
    
    // View 조립
    init(sections: [SectionData]){
        super.init(frame: .zero)
        collectionView.backgroundColor = .black
        collectionView.collectionViewLayout = createLayout(sections: sections) // 여기서 레이아웃 끼우고
        collectionView.register(SectionHeaderView.self, forSupplementaryViewOfKind: UICollectionView.elementKindSectionHeader, withReuseIdentifier: SectionHeaderView.id) // 헤더 등록
        collectionView.register(ImageCell.self, forCellWithReuseIdentifier: ImageCell.id) // 셀 등록
        
        addSubview(collectionView)
        addSubview(topHeader)
        addSubview(bottomTabBar)
        
        bottomTabBar.snp.makeConstraints {
            $0.leading.trailing.bottom.equalToSuperview()
            $0.height.equalTo(85)
        }
        collectionView.snp.makeConstraints {
            $0.top.leading.trailing.equalTo(safeAreaLayoutGuide)
            $0.bottom.equalTo(bottomTabBar.snp.top)
        }
        topHeader.snp.makeConstraints {
            $0.top.leading.trailing.equalTo(safeAreaLayoutGuide)
        }
    }
    
    required init(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    
    
    
    
    
    
    
    
    
    
    
    private func createLayout(sections: [SectionData]) -> UICollectionViewCompositionalLayout {
        return UICollectionViewCompositionalLayout { sectionIndex, environment in
            
            switch sections[sectionIndex].type {
            case .Big: // 매우 큰 배너
                let item = NSCollectionLayoutItem(
                    layoutSize: .init(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1)))
                
                let group = NSCollectionLayoutGroup.horizontal(
                    layoutSize: .init(widthDimension: .absolute(354), heightDimension: .absolute(502)),
                    subitems: [item])
                
                let section = NSCollectionLayoutSection(group: group)
                section.orthogonalScrollingBehavior = .groupPagingCentered
                section.interGroupSpacing = 8
                section.contentInsets = .init(top: 99, leading: 0, bottom: 0, trailing: 0)
                
                return section
                
            case .Medium: // 포스터 배너
                let item = NSCollectionLayoutItem(
                    layoutSize: .init(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1)))
                
                let group = NSCollectionLayoutGroup.horizontal(
                    layoutSize: .init(widthDimension: .absolute(115), heightDimension: .absolute(174)),
                    subitems: [item])
                
                let section = NSCollectionLayoutSection(group: group)
                section.orthogonalScrollingBehavior = .continuous
                section.interGroupSpacing = 8
                section.contentInsets = .init(top: 10, leading: 16, bottom: 20, trailing: 0)
                
                if sections[sectionIndex].title != nil {
                    let headersize = NSCollectionLayoutSize(
                        widthDimension: .fractionalWidth(1), heightDimension: .estimated(24)
                    )
                    let header = NSCollectionLayoutBoundarySupplementaryItem(
                        layoutSize: headersize,
                        elementKind: UICollectionView.elementKindSectionHeader,
                        alignment: .top
                    )
                    section.boundarySupplementaryItems = [header]
                }
                return section
                
            case .Small: // 작은 썸네일 배너
                let item = NSCollectionLayoutItem(
                    layoutSize: .init(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1)))
                
                let group = NSCollectionLayoutGroup.horizontal(
                    layoutSize: .init(widthDimension: .absolute(82), heightDimension: .absolute(82)),
                    subitems: [item])
                
                let section = NSCollectionLayoutSection(group: group)
                section.orthogonalScrollingBehavior = .continuous
                section.interGroupSpacing = 8
                section.contentInsets = .init(top: 10, leading: 16, bottom: 20, trailing: 0)
                return section

            case .Advertiesment: // 광고 배너
                let item = NSCollectionLayoutItem(
                    layoutSize: .init(widthDimension: .fractionalWidth(1), heightDimension: .fractionalHeight(1)))
                
                let group = NSCollectionLayoutGroup.horizontal(
                    layoutSize: .init(widthDimension: .absolute(371), heightDimension: .absolute(89)),
                    subitems: [item])
                
                let section = NSCollectionLayoutSection(group: group)
                section.orthogonalScrollingBehavior = .none
                section.contentInsets = .init(top: 10, leading: 16, bottom: 20, trailing: 0)
                return section
                
            }
        }
    }
    
    
    
    
}

