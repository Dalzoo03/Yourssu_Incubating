//
//  MyBusConfig.swift
//  HBus
//
//  Created by 황문주 on 7/3/26.
//

import Foundation

struct RouteStop {
    let label: String // "후문" / "풍무역" / "김포공항"
    let stationId: String // 정류소 ID
    let useTimetable: Bool // true=시간표만(집앞), false=실시간 API로만 (집 아닌 곳)
}

struct MyRoute {
    let name: String // 카드 표시명 "20(N)" / "70C"
    let matchNames: [String] // 많은 버스 중 20, 20N, 70C만 가져올꺼라서 미리 배열로 묶어둠
    let timetableKey: String // 시간표 찾을 때 쓸 Key
    let dest: String // 방향 표시용
    let stops: [RouteStop] // [0]=집앞(후문), [1]=올 때(풍무역/공항)
}

struct MyBusConfig {
    
    private init() {} // 객체 생성 막아버리기

    static let busStopTabs = ["2단지 후문", "풍무역·김포공항"]

    static let routes: [MyRoute] = [
        MyRoute(name: "20(N)",
                matchNames: ["20", "20N"],   // 낮=20, 심야=20N
                timetableKey: "20(N)",
                dest: "풍무역 방면",
                stops: [
                    RouteStop(label: "후문",   stationId: "232000065", useTimetable: true),   // 나가는 방향
                    // 시간표로만 가져오는게 여기는 실시간이 랜덤하게 떠서 의미가 없음
                    RouteStop(label: "풍무역", stationId: "232000359", useTimetable: false),  // 올때 집방향
                ]),
        MyRoute(name: "70C",
                matchNames: ["70C"],
                timetableKey: "70C",
                dest: "김포공항 방면",
                stops: [
                    RouteStop(label: "후문",     stationId: "232000065", useTimetable: true),
                    // 시간표로만 가져오는게 여기는 실시간이 랜덤하게 떠서 의미가 없음
                    RouteStop(label: "김포공항", stationId: "115000948", useTimetable: false),
                ]),
    ]
}

