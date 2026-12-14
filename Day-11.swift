// enum learning

enum TrafficSignal {
    case red
    case yellow
    case green
}

let currentSignal = TrafficSignal.green
    print("bhjuygvgygi",currentSignal)


    enum orderStatus {
        case orderFood
        case outForDelivered
        case delivered
    }
    var myOrederStatus = orderStatus.delivered
    print("Tracking",myOrederStatus)


// switch statement learning

func getSignalMessage(signal:TrafficSignal) -> String {
    switch signal {
        case .red:
            return "Stop"
        case .yellow:
            return "ready"
        case .green:
            return "go"    
    }
}
let signalMessage = getSignalMessage(signal: .yellow)
     print(signalMessage)

     enum weatherType {
        case summer
        case winter
        case rainy
     }


    func getWeatherAdvice(weather:weatherType) -> String {
        switch weather {
            case .summer:
                return "drink water"
            case .winter:
                return "wear jacket"
            case .rainy:
            return "use raincoat"
        }
    } 
    let todayAdvice = getWeatherAdvice(weather: .summer)
        print(todayAdvice)