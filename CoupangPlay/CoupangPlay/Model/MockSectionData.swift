// 객체화(수정)를 막기 위해 enum 사용
// 실제 데이터 목록
enum MockSectionData{
    static let allData: [SectionData] = [
        SectionData(type: .Big, title: nil, items: [
            Content(imageName: "image 14", badge: "SeriesLabel"),
            Content(imageName: "image 14", badge: "SeriesLabel"),
            Content(imageName: "image 14", badge: "SeriesLabel")
        ]),
        SectionData(type: .Small, title: nil, items: [
            Content(imageName: "image 26"),
            Content(imageName: "image 30"),
            Content(imageName: "image 20"),
            Content(imageName: "image 21"),
            Content(imageName: "image 22")
        ]),
        SectionData(type: .Medium, title: "이번주 인기작 TOP 20 ",items:[
            Content(imageName: "image 11", badge: "SeriesLabel"),
            Content(imageName: "image 12")
        ]),
        SectionData(type: .Advertiesment, title: nil, items: [
            Content(imageName: "image 29")
        ]),
        SectionData(type: .Medium, title: "새로 올라올 컨텐츠 >", items: [
            Content(imageName: "image 23", badge: "MovieLabel"),
            Content(imageName: "image 15", badge: "SeriesLabel"),
            Content(imageName: "image 16", badge: "SeriesLabel")
        ]),
        SectionData(type: .Medium, title: "경제로 보는 세상 >", items: [
            Content(imageName: "image 6", badge: "EbsLabel"),
            Content(imageName: "image 7", badge: "EbsLabel"),
            Content(imageName: "image 8", badge: "EbsLabel"),
            Content(imageName: "image 9", badge: "EbsLabel")
        ]),
        SectionData(type: .Small, title: nil, items: [
            Content(imageName: "image 24"),
            Content(imageName: "image 25"),
            Content(imageName: "image 26"),
            Content(imageName: "image 27"),
            Content(imageName: "image 28")
        ]),
        SectionData(type: .Medium, title: "관계의 균열 >", items: [
            Content(imageName: "image 1"),
            Content(imageName: "image 2"),
            Content(imageName: "image 3")
        ])
    ]
}

