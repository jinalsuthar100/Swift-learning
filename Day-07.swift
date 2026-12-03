var currentBatteryPercentage = 40

while currentBatteryPercentage < 100 {
    print("Charging... Battery abhi \(currentBatteryPercentage)% hai 🔌")
    currentBatteryPercentage += 20
}

print("Phone 100% charge ho gaya! ✅")

var accountBalance = 2000
let withdrawalAmount = 500
while accountBalance >= withdrawalAmount {
    accountBalance -= withdrawalAmount
    print("\(withdrawalAmount) nikale gaye. Bacha hua balance: \(accountBalance)")

}
print("balance kam hai, ab or paise nhi nikl skte.\(accountBalance)")

var remaingSeconds = 5
while remaingSeconds > 0 {
    print("time left: \(remaingSeconds) seconds")
    remaingSeconds -= 1
}
print("time is up", remaingSeconds)

func welcomeMessage(name: String) {
    print("swagat hai, \(name) ")
}
welcomeMessage(name: "John")
welcomeMessage(name: "Riya")

// Sum example

func sum(a: Int, b: Int ) -> Int {
    var total: Int = 0
    total = a+b
    return total
}

let addition = sum(a:1, b:3)
print("sum is \(addition)")


func isEligibleForVote(userage: Int) -> Bool{
    if userage >= 18 {
        return true
    } else {
        return false
    }

}
let canJinalVote = isEligibleForVote(userage:15)
    print("kya vote de skte hai? \(canJinalVote)")