// Cell 1개에 Image랑 Badge
struct Content {
    let imageName : String
    let badge: String?
    
    // badge 기본값은 nil로 해서 필요한 Cell에만 추가
    init (imageName: String, badge: String? = nil) {
        self.imageName = imageName
        self.badge = badge
    }
}
