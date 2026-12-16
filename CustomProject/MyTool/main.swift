import Foundation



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
