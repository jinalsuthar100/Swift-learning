let roomNames = ["Kitchen", "Bedroom", "Living Room", "Balcony"]

for roomName in roomNames {
    print("Checking \(roomName)...")
    if roomName == "Bedroom" {
        print("Found the keys!")
        break   // Chaabi mil gayi, ab aage check karne ki zaroorat nahi
    }
}


let itemPrices = [100, 0, 250, 0, 80]

for itemPrice in itemPrices {
    if itemPrice == 0 { // Free me nahi milega...
        continue   // 0 price wale item ko skip karo
    }
    print("Item price: ₹\(itemPrice)")
}

let queue = [
    "Boy 1",
    "Boy 2",
    "Boy 3",
    "Boy 4",
    "Girl",
    "Boy 5",
    "Boy 6",
    "Boy 7",
    "Boy 8",
    "Boy 9"
]

for person in queue {
    print("XYZ")
    if person == "Girl" {
        continue // Skip the current person
    }

    print("Juice given to \(person)")

}

 func getItemPrice(itemName: String, menu:[String: Int]) -> Int {
    return menu[itemName, default: 0]
 }
 let cafeMenu: [String: Int] = ["Tea": 20, "Coffee": 50, "Sandwich":100]
     print("Coffee Price: \(getItemPrice(itemName:"Coffee", menu: cafeMenu))")
     print("Sandwich Price: \(getItemPrice(itemName:"Sandwich", menu: cafeMenu))")

     for dishName in cafeMenu.keys {
                print("Available: \(dishName)")
     }

     for dishName in cafeMenu.values {
      
                print("values are: \(dishName)")
     }

     func calculateAverage(totalMaks: Int, subjectCount: Int) -> Double{
        return Double(totalMaks) / Double(subjectCount)
     }
       let averageScore = calculateAverage(totalMaks:500, subjectCount:5)
            print("Average: /(200)")

    let userAge = "car"
     let nextYearAge = Int(userAge) ?? 0
        print("Next year age \(nextYearAge + 1)") 

    let thisYear = 2026
    let nextYear = thisYear + 1
    let yearValueString: String = String(nextYear) 
      print(nextYear)
let boolValue = false
let strValue = String(boolValue) 
print("strValue is===>>", strValue)

////////
var x: Int = 5
var newX = Double(x)
var y = "abc"
var y1: Int = Int(y) ?? 0
print("y1New===", y1)

var stepCount = 0 {
    didSet {
        if stepCount >= 5000 {
            print("Goal achived! Steps: \(stepCount)")
        }
    }
}
stepCount = 3000
stepCount = 5200