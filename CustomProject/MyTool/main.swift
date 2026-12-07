import Foundation


print("learningswift")
print("1")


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
