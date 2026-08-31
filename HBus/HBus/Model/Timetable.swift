//
//  Timetable.swift
//  HBus
//
//  Created by 황문주 on 7/1/26.
//

import Foundation

enum Timetable {

    // 자정 넘김도 그날로 포함함
    // 평일 = 월~금, 주말 = 토·일 (공휴일은 주말로)

    // 20번 버스
    static let route20_weekday: [String] = [
        "05:50","06:00","06:08","06:16","06:24","06:33","06:42","06:51","07:00","07:09",
        "07:18","07:27","07:36","07:45","07:54","08:03","08:12","08:21","08:30","08:39",
        "08:48","08:57","09:06","09:15","09:24","09:33","09:42","09:51","10:00","10:08",
        "10:16","10:24","10:32","10:40","10:51","11:02","11:13","11:24","11:35","11:44",
        "11:53","12:02","12:11","12:20","12:30","12:40","12:50","13:00","13:10","13:19",
        "13:28","13:37","13:46","13:56","14:06","14:16","14:26","14:36","14:46","14:52",
        "14:58","15:06","15:14","15:22","15:30","15:38","15:46","15:54","16:02","16:10",
        "16:18","16:26","16:34","16:42","16:50","17:02","17:14","17:24","17:34","17:46",
        "17:58","18:10","18:22","18:34","18:46","18:58","19:10","19:22","19:34","19:46",
        "19:58","20:10","20:20","20:30","20:40","20:50","21:00","21:10","21:20","21:30",
        "21:40","21:50","22:00"
    ]
    static let route20_weekend: [String] = [
        "07:00","07:11","07:22","07:33","07:44","07:55","08:06","08:17","08:29","08:41",
        "08:53","09:05","09:17","09:29","09:43","09:57","10:13","10:33","10:53","11:13",
        "11:29","11:49","12:05","12:25","12:43","12:59","13:07","13:19","13:31","13:43",
        "13:55","14:07","14:19","14:31","14:43","14:55","15:07","15:19","15:31","15:45",
        "15:57","16:09","16:23","16:37","16:57","17:17","17:37","17:55","18:13","18:32",
        "18:50","19:08","19:24","19:36","19:48","20:00","20:12","20:24","20:36","20:48",
        "21:00","21:12","21:24","21:36","21:48","22:00"
    ]

    // 20N 버스 (참고로 평일, 주말 시간표 동일
    static let route20N: [String] = [
        "22:10","22:34","22:58","23:22","23:46","24:10"
    ]


    // 70C (힐스테이트2단지정문 출발 기준인데, 사실상 후문과 별 차이 없음)
    static let route70C_weekday: [String] = [
        "06:00","06:30","06:40","06:50","07:00","07:10","07:20","07:30","07:40","07:50",
        "08:00","08:10","08:20","08:30","08:55","09:20","09:45","10:20","10:50","11:20",
        "12:00","12:40","13:20","13:50","14:20","14:50","15:15","15:40","16:05","16:30",
        "16:55","17:15","17:35","17:55","18:15","18:40","19:05","19:30","19:55","20:20",
        "20:45","21:10","21:35","22:00"
    ]
    static let route70C_weekend: [String] = [
        "06:00","06:20","06:45","07:10","07:35","08:00","08:25","08:50","09:15","09:40",
        "10:10","10:40","11:10","11:50","12:30","13:10","13:40","14:05","14:30","14:55",
        "15:20","15:45","16:10","16:35","17:00","17:25","17:50","18:15","18:40","19:05",
        "19:30","20:00","20:30","21:00","21:30","22:00"
    ]


    static func isWeekend(_ date: Date) -> Bool {
        // Calendar.currnet 이게 아이폰 달력 시스템
        // .component(.weekday, from: date) 그날 요일 번호를 뽑아오기
        let weekday = Calendar.current.component(.weekday, from: date)  // 1=일, 7=토
        if weekday == 1 || weekday == 7 {
            return true
        } else {
            return false
        }
    }
    
    // 시간을 분으로 전환하는 함수
    static func toMinutes(_ hm: String) -> Int {
        let parts = hm.split(separator: ":")   // "05:50" → ["05", "50"]
        let hour: Int = Int(parts[0]) ?? 0
        let minute: Int = Int(parts[1]) ?? 0
        return hour * 60 + minute
    }
    
    // 분을 다시 시간으로 전환하는 함수
    static func clockString(_ minutes: Int) -> String {
        let hour = (minutes / 60) % 24    // % 24 로 24시 → 0시
        let minute = minutes % 60
        return String(format: "%02d:%02d", hour, minute)
    }

    // 버스의 시간표 주는 함수
    // 참고로 : Date = Date() 이렇게 하면 안넘기면 기본값으로 Date() 값이 들어감
    static func schedule(routeName: String, date: Date = Date()) -> [Int] {
        let weekend = isWeekend(date) // 주말인가? 공휴일이나

        // 어떤 버스인지? 주말인지? 확인해서 넘기기 배열
        var timeStrings: [String] = [] // 받을 배열
        
        if routeName == "70C" {
            if weekend {
                timeStrings = route70C_weekend
            } else {
                timeStrings = route70C_weekday
            }
        }
        // 20 + 20N 합쳐서 바로 줌
        else if routeName == "20(N)" {
            if weekend {
                timeStrings = route20_weekend + route20N
            } else {
                timeStrings = route20_weekday + route20N
            }
        }

        // 문자열 → 분으로 하나씩 변환하는 함수 (toMinutes사용)
        var minutes: [Int] = []
        for time in timeStrings {
            minutes.append(toMinutes(time))
        }

        // 오름차순 정렬
        minutes.sort()
        return minutes
    }
    
    // 이거 20N 24시 10분에도 있어서 그럼
    static func nowInMinutes(_ date: Date = Date()) -> Int {
        let comps = Calendar.current.dateComponents([.hour, .minute], from: date)
        let hour = comps.hour ?? 0
        let minute = comps.minute ?? 0
        var now = hour * 60 + minute
        if now < 60 {   // 60분 = 새벽 1시 이전이면?
            now += 1440 // 24시간 더해주기
        }
        return now
    }
    
    // 다음 차까지 남은 분 return
    static func minutesUntilNext(routeName: String, date: Date = Date()) -> Int? {
        let times = schedule(routeName: routeName, date: date)
        if times.isEmpty { return nil }

        let now = nowInMinutes(date) // 지금 시간 분으로 받아서

        // 오늘 시간표를 앞에서부터 훑어 지금 이후 첫 차를 찾음
        for busTime in times {
            if busTime >= now {
                return busTime - now   // 남은 분
            }
        }

        // return 못했다면 첫 차로 지정해두기
        let firstBus = times[0]
        return firstBus + 1440 - now
    }
    
    // 다음 차 출발 시간 -> 몇 시 출발 예정 문구를 위해 필요함
    static func nextDepartureClock(routeName: String, date: Date = Date()) -> String? {
        let times = schedule(routeName: routeName, date: date)
        if times.isEmpty { return nil }

        let now = nowInMinutes(date)

        for busTime in times {
            if busTime >= now {
                return clockString(busTime) // 다시 시간으로
            }
        }
        // 첫 차로 지정
        return clockString(times[0])
    }

    // 다음 버스 분 값 강조, 그 하이라이트 하기위한
    static func nextDepartureMinutes(routeName: String, date: Date = Date()) -> Int? {
        let times = schedule(routeName: routeName, date: date)
        let now = nowInMinutes(date)

        for busTime in times {
            if busTime >= now {
                return busTime
            }
        }
        return nil
    }
}

