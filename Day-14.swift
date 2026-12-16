//repeat-while Loop


var pinAttempt = 1

repeat {
    print("Checking ATM PIN...Attempt \(pinAttempt)")
    pinAttempt += 2
}  while pinAttempt >= 5

///Array ke filter aur map
func getAffordablePriced(allPrices: [Int], maxBudget: Int) -> [Int] {
    return allPrices.filter { price in 
        return price <= maxBudget

    }
}
let shoeprice = [500, 200, 800, 1000]
 print("Under 500: \(getAffordablePriced(allPrices:shoeprice, maxBudget: 500))")

 let originalPrices = [500, 850, 350]
 let discountedPrices = originalPrices.map { price in
        return price - 50
 }
    print("After Discount: \(discountedPrices)")
     
    let mobilePrices = [15000 ,25000, 50000]
    let discounted = mobilePrices.map { price in
            return price - 1000 

    }
        print("After Discount: \(discounted)")

 //enum with Raw Values (String / Int)

 enum DeliveryStatus: String {
    case packed = "Your order is Packed"
    case shipped = "Your order is on the way"
    case delivered = "Your order is delivered"
 }
 let currentStatus = DeliveryStatus.packed
 print(currentStatus.rawValue)


 enum MedalRank: Int {
    case gold = 1
    case sliver = 2
    case bronze = 3
 }
 func getRankText(rank: MedalRank) -> String {
    return "You got rank \(rank.rawValue)"
 }
 print(getRankText(rank: .gold))

 //Error Handling (throws, do, try, catch)

 enum BankError: Error {
    case insufficientBalance
 }
 func withdrawMoney(currentBalance: Int, amountToWithdraw: Int) throws-> Int {
        if amountToWithdraw > currentBalance {
            throw BankError.insufficientBalance
        }
         return currentBalance - amountToWithdraw
  }

        do {
            let remainingBalance = try withdrawMoney(currentBalance: 500, amountToWithdraw:200)
                print("RemainingBalance: \(remainingBalance)")
        } catch {
            print("Error: Balance kam hai")
        }



 enum PasswordError: Error {
    case tooShort
}

func validatePassword(passwordInput: String) throws -> String {
    if passwordInput.count < 6 {
        throw PasswordError.tooShort
    }
    return "Password is strong!"
}

do {
    let resultMessage = try validatePassword(passwordInput: "123456")
    print(resultMessage)
} catch {
    print("Password kam se kam 6 characters ka hona chahiye!")
}
 