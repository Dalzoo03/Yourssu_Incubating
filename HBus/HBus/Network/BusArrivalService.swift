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
//          "routeName": 20,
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
//          "routeName": "70C",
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

enum NetworkError: Int, Error, CustomStringConvertible {
    
    var description: String { errorDescription }
    
    case requestEncodingError // 요청 만들때 error
    case missingAPIKey
    case responseDecodingError // 응답 디코팅 error
    case responseError // 응답 error
    case unknownError
    case badRequest = 400
    case notFoundError = 404
    case internalServerError = 500
    
    var errorDescription: String {
        switch self {
        case .requestEncodingError:  return "요청을 만들지 못했습니다."
        case .missingAPIKey:         return "API 키가 설정되지 않았습니다. Secrets.xcconfig를 확인해 주세요."
        case .responseDecodingError: return "응답 해석에 실패했습니다."
        case .responseError:         return "서버 응답이 올바르지 않습니다."
        case .badRequest:            return "400: 잘못된 요청"
        case .notFoundError:         return "404: 정보를 찾을 수 없습니다."
        case .internalServerError:   return "500: 서버 내부 오류"
        case .unknownError:          return "알 수 없는 오류가 발생했습니다."
        }
    }
}

final class BusArrivalService {
    static let shared = BusArrivalService() // 싱글톤으로
    private init() {} // 밖에서 객체 못만들게 막아버리기
    
    private let baseURL = "https://apis.data.go.kr/6410000"
    private let path = "/busarrivalservice/v2/getBusArrivalListv2" // 사용하는 API가 한개라서 그냥 상수로 선언
    
    func makeRequest(stationID: String) throws -> URLRequest {
        guard let serviceKey = Bundle.main.object(forInfoDictionaryKey: "BUS_SERVICE_KEY") as? String,
              !serviceKey.isEmpty,
              !serviceKey.contains("$(") else {
            throw NetworkError.missingAPIKey
        }

        var comps = URLComponents(string: baseURL + path) // 이게 URL를 합쳐주는 URLComponents
        comps?.queryItems = [
            URLQueryItem(name: "serviceKey", value: serviceKey),
            URLQueryItem(name: "stationId", value: stationID),
            URLQueryItem(name: "format", value: "json")
        ]
        guard let url = comps?.url else { throw NetworkError.requestEncodingError } // 만일 URL 조립했는데 nil일떄 보호
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        //        request.addValue("application/json", forHTTPHeaderField: "Content-Type")
        //        request.httpBody = body
        return request
    }
    
    func fetchBusArrivals(stationID: String) async throws -> [BusArrivalItemDTO] {
        let request = try makeRequest(stationID: stationID)
        
        let (data, response) = try await URLSession.shared.data(for: request)
        
        guard let http = response as? HTTPURLResponse, (200...299).contains(http.statusCode) else {
            throw NetworkError.responseError
        }
        
        let dto: BusArrivalResponseDTO
        do { dto = try JSONDecoder().decode(BusArrivalResponseDTO.self, from: data)}
        catch { throw NetworkError.responseDecodingError}
        
        return dto.response.msgBody?.busArrivalList ?? []
    }
}
