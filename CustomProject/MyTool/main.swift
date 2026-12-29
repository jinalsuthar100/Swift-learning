import Foundation


protocol Animal<Food> {
    associatedtype Food
    func eat(food: Food)
}

struct Cow: Animal {
    func eat(food: String) {
        print("Eating", food)
    }
}

struct Dog: Animal {
    func eat(food: String) {
        print("Eating", food)
    }
}

//var animal: any Animal = Cow()
//animal = Dog()


func getAnimal() -> some Animal<String> {
    return Cow()
}
let animal = getAnimal()


animal.eat(food: "Grass")



print("---")










func cleanKitchen(hasSoap: Bool) -> String {
    print("Entered kitchen.")
    defer {
        print("Switched off the kitchen light.")   // End me chalega
    }

    print("A")
    if !hasSoap {
        print("B")
        return "No soap found, coming back!"
    }
    return "Kitchen is sparkling clean!"
}
let valueOfFunctionReturn = cleanKitchen(hasSoap: false)
print(valueOfFunctionReturn)
print("End")


struct CouponCode {
    let codeText: String

    init?(enteredCode: String) {
        if enteredCode.count < 4 {
            return nil
        }
        self.codeText = enteredCode
    }
}

if let validCoupon = CouponCode(enteredCode: "SAVE50") {
    print("Coupon applied: \(validCoupon.codeText)")
} else {
    print("Invalid coupon code!")
}


func calculateCartTotal(itemPrices: [Int]) -> Int {
    return itemPrices.reduce(0) { currentTotal, price in
        print("current Total", currentTotal)
        print("price", price)
        print(" currentTotal + price ",  currentTotal + price)

        
    return currentTotal + price
        
    }
}
let groceryPrices = [500, 2000, 500]
    print("Total Bill: \(calculateCartTotal(itemPrices: groceryPrices))")

print("sum-->", groceryPrices)



var stepCount = 0 {
    didSet {
        if stepCount >= 5000 {
            print("Goal achieved! Steps: \(stepCount)")
        } else {
            print(stepCount)
        }
    }
}

stepCount = 1
stepCount = 2

stepCount = 3
stepCount = 5200   // Goal achieved! print hoga
print("finished")
print("finished")




let roomNames = ["Kitchen", "Bedroom", "Living Room", "Balcony"]

for roomName in roomNames {
    print("Checking \(roomName)...")
   
    if roomName == "Kitchen" {
        print("Found the keys!")
        continue
    }

    if roomName == "Kitchen" {
       print("4 lights")
    }

}



print("learningswift")
print("1")

let name: String? = nil


if (name ?? "").isEmpty {
    print(" name is empty")
}

func checkNameUsingIfLet() {
    if let nameValue = name {
        print("C")
    }
    print("D")
}


func checkName() {
    guard let unWrapName = name else {
        print("A")
        return
    }
    //
}

checkName()
checkNameUsingIfLet()
print("B")

for floorNumber in 1...5 {
   if floorNumber == 4 {
       continue
   }
   print("hello")
   print("Hi")
   print(floorNumber)
}

print("2")

func showWelcomeMessage() {
    print("Swagat hai, Jinal! Aaj hum Functions seekh rahe hain.")
}
print("3")

// Function ko call karna (chalana):
showWelcomeMessage()
