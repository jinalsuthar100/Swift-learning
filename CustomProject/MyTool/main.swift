import Foundation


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
