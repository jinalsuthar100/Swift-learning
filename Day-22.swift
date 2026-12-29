//inout Parameters

func addCashBack(balance: inout Int, cashbackAmount: Int) -> String {
    balance += cashbackAmount
    return "Cashback added! New Balance: \(balance)"
}

var myWalletBalance = 500
print(addCashBack(balance: &myWalletBalance, cashbackAmount:50))
print("Original Variable: \(myWalletBalance)")

//////
func swapScore(firstScore: inout Int, secondScore: inout Int) -> String {
    let tempScore = firstScore
    firstScore = secondScore
    secondScore = tempScore
    return "Swapped!"
}

var playerOne = 10
var playerTwo = 50
print(swapScore(firstScore: &playerOne, secondScore: &playerTwo))
print("Player 1: \(playerOne), Player 2: \(playerTwo))")

//Type Casting (is aur as?)

class Vehicle {}
class Car: Vehicle { let seats = 4}
class Bike: Vehicle {}

func countCars(vehicles: [Vehicle]) -> Int {
    var carCount = 0
    for vehicle in vehicles {
      if vehicle is Car {
        carCount += 1
      }
    }

    return carCount
}

let parkedVehicles: [Vehicle] = [Car(), Bike(), Car()]
print("Total Cars: \(countCars(vehicles: parkedVehicles))")

//
for vehicle in parkedVehicles {
    if let car = vehicle as? Car {
        print("Found a Car with \(car.seats) seats")
    }
}


//Identifiable Protocol (id)

import Foundation

struct TodoTask: Identifiable {
    let id = UUID()
    let taskTitle: String

}

func getTaskLable(task: TodoTask) -> String {
    return "Tasks: \(task.taskTitle) (ID: \(task.id))"

}

let morningTask = TodoTask(taskTitle: "Buy Milk")
print(getTaskLable(task: morningTask))


///////////

struct StoreItem: Identifiable {
    let id: Int
    let itemName: String
}

let teaPack = StoreItem(id:101, itemName: "Green Tea")
print("Item #\(teaPack.id): \(teaPack.itemName)")

//ARC & weak var (Memory Leak se Bachna)

class Person {
    let personName: String
    var myPhone: MobilePhone?
    init(personName: String) { self.personName = personName}

}

class MobilePhone {
    let brandName: String
    weak var owner: Person? 
    init(brandName: String) {self.brandName = brandName}

    func getOwnerName() -> String {
        return owner?.personName ?? "No Owner"
    }
}

let jinal = Person(personName: "Jinal")
let iphone = MobilePhone(brandName: "iphone")

jinal.myPhone = iphone
iphone.owner = jinal
print("Phone Owner: \(iphone.getOwnerName())")

/////////

class ShopCustomer {
    let customerName: String
    var latestOrder: FoodOrder?
    init(customerName: String) {self.customerName = customerName}

}

class FoodOrder {
    let dishName: String
    weak var customer: ShopCustomer?
    init(dishName: String) { self.dishName = dishName}

    func getOrderSummary() -> String {
    let name = customer?.customerName ?? "Guest"
    return "\(name) ordered \(dishName)"
    }
}

let firstCustomer = ShopCustomer(customerName: "jinal")
let pizzOrder = FoodOrder(dishName: "Margherita Pizza")

firstCustomer.latestOrder = pizzOrder
pizzOrder.customer = firstCustomer
print(pizzOrder.getOrderSummary())

//async / await Basics

func fetchWeatherReport(cityName: String) async -> String {
    return "\(cityName): 28c, Sunny!"

}

Task {
    let report = await fetchWeatherReport(cityName: "Mumbai")
    print(report)
}

///////////////
func fetchDeliveryMinute(orderId: Int) async -> Int {
    return 15

}

Task {
    let etaMinutes = await fetchDeliveryMinute(orderId: 405)
    print("Order arriving in \(etaMinutes) mins!")
}