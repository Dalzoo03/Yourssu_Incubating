//
//  HomeViewModel.swift
//  HBus
//
//  Created by 황문주 on 7/3/26.
//
import Foundation


// 카드 한장에 담을 거들
struct BusStatus {
    let route: String // 버스 이름(노선 이름)
    let timetableKey: String // 시간표 조회용 Key
    let stopLabel: String // "2단지후문" / "풍무역" / "김포공항"
    let dest: String
    let isLive: Bool // true=실시간 API, false=시간표
    let primary: String // "12분 후" / "도착 예정 없음" 큰 글씨로 띄울 Text
    let secondary: String? // "3정류소 전 · 저상" / "15:15 출발 · 시간표"
}

final class HomeViewModel {
    private let service = BusArrivalService.shared // Network 싱글톤 끌어오기
    
    var selectedStopIndex = 0 // 토글 할때 0이면 2단지후문 / 1이면 풍무역·김포공항
    var statuses: [BusStatus] = [] // 카드 목록 (배열)
    var lastUpdated: Date?
    var isLoading = false
    
    // 콜백 함수 / 나중에 Controller에서 사용
    var onUpdate: (() -> Void)? // 데이터 준비되면 갱신
    var onLoading: (() -> Void)?
    
    // 지금 탭이 어디 인지? 그걸 이제 정류장이 어딘지로 구분함
    var isTimetableTab: Bool {
        let firstRoute = MyBusConfig.routes.first
        let stop = firstRoute?.stops[selectedStopIndex]
        return stop?.useTimetable ?? false
    }
    
    func refresh() {
        let index = selectedStopIndex // 비동기 작업 중에 토글을 바꾸면 바뀌어서 refresh 시작되는 순간의 탭을 저장

        // 탭이 0 일 때 -> 네트워크 필요없고 정적 시간표로만
        if isTimetableTab {
            var result: [BusStatus] = []
            for route in MyBusConfig.routes {
                let stop = route.stops[index] // index = 0 (2단지 후문)
                let status = timetableStatus(route: route, stop: stop)
                result.append(status)
            }
            statuses = result
            lastUpdated = Date() // 갱신 시간 기록
            onUpdate?() // HomeViewController에게 새로고침하라고 말함
            return
        }

        // 탭이 1 일때, API 실시간으로
        isLoading = true
        onLoading?()

        // 이번에 조회할 정류소 ID 모으기
        var stationIds: [String] = []
        for route in MyBusConfig.routes {
            let id = route.stops[index].stationId // index = 1
            if !stationIds.contains(id) {   // 중복 아니면
                    stationIds.append(id)       // 정류장 추가
                }
        }
        
        // 비동기 시작 (백그라운드에서)
        Task {
            // 정류소마다 도착정보 가져오기
            var arrivalsByStation: [String: [BusArrivalItemDTO]] = [:]
            var errorMessage: String?
            for id in stationIds {
                do {
                    let arrivals = try await service.fetchBusArrivals(stationID: id)
                    arrivalsByStation[id] = arrivals
                } catch {
                    if errorMessage == nil { errorMessage = "\(error)" }
                }
            }

            // 버스(노선)마다 실시간 상태 만들기
            var result: [BusStatus] = []
            for route in MyBusConfig.routes {
                let stop = route.stops[index]
                let arrivals = arrivalsByStation[stop.stationId] ?? []
                let status = self.realtimeStatus(route: route, stop: stop, arrivals: arrivals)
                result.append(status)
            }

            // 화면 갱신은 메인 스레드에서만 꼭
            await MainActor.run {
                // 그새 탭이 바뀌었으면 낡은 결과 버림
                if index != self.selectedStopIndex { return }

                self.statuses = result // 만든 카드목록을 진짜 저장소(vm.statues)에 저장
                self.lastUpdated = Date()
                self.isLoading = false // 불러오는 중 표시 끄기 위함
                self.onUpdate?()
            }
        }
    }
    
    // 시간표로 BusStatus 만들기
    private func timetableStatus(route: MyRoute, stop: RouteStop) -> BusStatus {
        // 미리 만든 함수 사용
        let mins = Timetable.minutesUntilNext(routeName: route.timetableKey)
        let clock = Timetable.nextDepartureClock(routeName: route.timetableKey)

        // 큰 글씨는 남은 분 (없으면 "운행 정보 없음")
        var primaryText = "운행 정보 없음"
        if let mins = mins {
            primaryText = "\(mins)분 후"
        }

        // 작은 글씨는 출발 시각 (없으면 nil)
        var secondaryText: String? = nil
        if let clock = clock {
            secondaryText = "\(clock) 출발 예정"
        }
        
        // 카드 만들기
        return BusStatus(route: route.name,
                         timetableKey: route.timetableKey,
                         stopLabel: stop.label,
                         dest: route.dest,
                         isLive: false,
                         primary: primaryText,
                         secondary: secondaryText)
    }

    // 실시간(DTO)으로 BusStatus 만들기
    private func realtimeStatus(route: MyRoute, stop: RouteStop, arrivals: [BusArrivalItemDTO]) -> BusStatus {
        // 도착정보 중에서 내 버스(노선)이고 도착시간이 있는 첫 버스 찾기
        var liveBus: BusArrivalItemDTO? = nil // 찾을 버스를 담은 상자
        for bus in arrivals { // 해당 정류소의 모든 버스를 검사
            let name = bus.routeName ?? ""
            if route.matchNames.contains(name) && bus.predictTime1 != nil {
                liveBus = bus
                break   // 찾았으면 그만
            }
        }

        // 실시간 버스를 찾은 경우
        if let bus = liveBus {
            let eta = bus.predictTime1 ?? 0 // 남은 분 ETA
            // 글 추가해 나가면서 
            var parts: [String] = ["실시간"] // 작은 글씨칸에 넣을 곳
            if let loc = bus.locationNo1 {
                parts.append("\(loc)정류소 전")
            }
            if bus.lowPlate1 == 1 {
                parts.append("저상")
            }
            let secondaryText = parts.joined(separator: " · ")

            return BusStatus(route: route.name,
                             timetableKey: route.timetableKey,
                             stopLabel: stop.label,
                             dest: route.dest,
                             isLive: true,
                             primary: "\(eta)분 후",
                             secondary: secondaryText)
        }

        // 실시간 버스가 없는 경우
        return BusStatus(route: route.name,
                         timetableKey: route.timetableKey,
                         stopLabel: stop.label,
                         dest: route.dest,
                         isLive: false,
                         primary: "도착 예정 없음",
                         secondary: "실시간 정보 없음")
    }
}



