// 응답 JSON 형식
//{
//  "response": {
//    "comMsgHeader": "",
//    "msgHeader": {
//      "queryTime": "2026-07-03 17:04:26.192",
//      "resultCode": 0,
//      "resultMessage": "정상적으로 처리되었습니다."
//    },
//    "msgBody": {
//      "busArrivalList": [
//        {
//          "crowded1": "",
//          "crowded2": "",
//          "flag": "PASS",
//          "locationNo1": "",
//          "locationNo2": "",
//          "lowPlate1": "",
//          "lowPlate2": "",
//          "plateNo1": "",
//          "plateNo2": "",
//          "predictTime1": "",
//          "predictTime2": "",
//          "remainSeatCnt1": "",
//          "remainSeatCnt2": "",
//          "routeDestId": 232000427,
//          "routeDestName": "사우고.김포시청",
//          "routeId": 241460009,
//          "routeName": 20, // 버스 이름
//          "routeTypeCd": 30,
//          "staOrder": 2,
//          "stationId": 232000065,
//          "stationNm1": "",
//          "stationNm2": "",
//          "taglessCd1": "",
//          "taglessCd2": "",
//          "turnSeq": 7,
//          "vehId1": "",
//          "vehId2": ""
//        },
//        {
//          "crowded1": "",
//          "crowded2": "",
//          "flag": "PASS",
//          "locationNo1": "",
//          "locationNo2": "",
//          "lowPlate1": "",
//          "lowPlate2": "",
//          "plateNo1": "",
//          "plateNo2": "",
//          "predictTime1": "",
//          "predictTime2": "",
//          "remainSeatCnt1": "",
//          "remainSeatCnt2": "",
//          "routeDestId": 115000948,
//          "routeDestName": "김포공항역3번출구",
//          "routeId": 232000145,
//          "routeName": "70C", // 버스 이름
//          "routeTypeCd": 13,
//          "staOrder": 2,
//          "stationId": 232000065,
//          "stationNm1": "",
//          "stationNm2": "",
//          "taglessCd1": "",
//          "taglessCd2": "",
//          "turnSeq": 9,
//          "vehId1": "",
//          "vehId2": ""
//        }
//      ]
//    }
//  }
//}

import Foundation

// 하필 버스 이름에 70C 20N 등 String이 있어서 Int말고 문자열 그냥 통일하기 위해서 FlexString 자료형 사용
// 사실 BusArrivalItemDTO에서 init을 만져서 flexString 함수로 처리하고 싶었는데 모르겠어서 그냥 새 타입으로 처리하고 사용할 때 .values()로 꺼내서 사용하는 방식으로 채택함.
struct FlexString: Decodable {
    let value: String
    init(from decoder: Decoder) throws {
        let c = try decoder.singleValueContainer()
        
        if let s = try? c.decode(String.self) {
            value = s.trimmingCharacters(in: .whitespaces)
        } else if let i = try? c.decode(Int.self) {
            value = String(i)
        } else {
            value = ""
        }
    }
}


struct BusArrivalResponseDTO: Decodable {
    let response: Body

    struct Body: Decodable {
        let msgHeader: Header?
        let msgBody: List?
    }
    struct Header: Decodable {
        let resultCode: Int?
        let resultMessage: String?
    }
    struct List: Decodable {
        let busArrivalList: [BusArrivalItemDTO]?
    }
}


// 처음에 Int? 타입으로 받았더니 서버가 빈 문자열로 줘서 API가 작동안해서  init으로 

struct BusArrivalItemDTO: Decodable {
    let routeName: String?      // 버스 이름
    let predictTime1: Int?      // 남은 분
    let locationNo1: Int?       // 몇 정류소 전인지
    let lowPlate1: Int?         // 0:일반 1:저상 2:2층 이라네요
    let flag: String?           // RUN/PASS:운행 중, STOP:종료
}
