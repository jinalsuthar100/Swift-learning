//CaseIterable (enum.allCases)

enum CoffeeSize: String, CaseIterable {
    case small = "small"
    case medium = "medium"
    case large = "large"
}

func getTotalSizeOption() -> Int {
    return CoffeeSize.allCases.count
}

print("Total Coffee Sizes: \(getTotalSizeOption())")
for size in CoffeeSize.allCases {
    print("Available size: \(size.rawValue)")
}

/////
enum AppPymentOption: String, CaseIterable {
    case upi = "UPI"
    case cash = "cash on Delivery"
    case card = "Debit Card"
}
for option in AppPymentOption.allCases {
    print("Pay via: \(option.rawValue)")
}

//willSet vs didSet

var carSpeed = 40 {
    willSet {
        print("Speed badal kar \(newValue) km/h hone vali hai")
    }
    didSet {
        print("Speed \(oldValue) se \(carSpeed) km/h ho gayi")
    }
}
carSpeed = 65 

////////
var cartItemCount = 0 {
    willSet {
        print("Cart me ab \(newValue) items hone vale hai")
    }
    didSet {
        print("Cart updated! Pehle \(oldValue) the, ab(cartItemCount) hain")
    }
}
cartItemCount = 3

//Function ke Andar Closure Pass Karna (Callback)

func confirmFoodOrder(dishName: String, onConfirm: (String) -> String) -> String {
    return onConfirm(dishName)
}

let orderResult = confirmFoodOrder(dishName: "Paneer Tikka") {
    orderedDish in
        return "Order confirmed for \(orderedDish)!"
}
print(orderResult)

///////////
func applyOffer(price: Int, disscountRule: (Int) -> Int) -> Int {
    return disscountRule(price)
}
let finalAmount = applyOffer(price:500) { originalPrice in 
    originalPrice - 200
}
print("final Payable: \(finalAmount)")

//lazy var (Zaroorat Padne par Hi Banana)

struct UserDashboard {
    let userName: String

    lazy var welcomeBanner: String = {
        print("Creating banner for \(userName)...")
        return "Welcome back, \(userName)!"
    }()
}

var myDashboard = UserDashboard(userName: "Ram")
print("Dashboard open hua.")
print(myDashboard.welcomeBanner)

///////
struct ReportCard {
    let studentName: String
    let markList: [Int]

    lazy var totalMarks: Int = {
        print("Calculating total marks...")
        return markList.reduce(0, +)
    }()
}

var jinalReport = ReportCard(studentName: "jinal", markList: [80,55,90])
print("Report ready hai")
print("Total: \(jinalReport.totalMarks)")