//Closures Basics (Bina Naam ka Function)

let greetCustomer = { (customerName: String) -> String in
    return "Wel come to our Store, \(customerName)"

}
let userName = "Tanu"
let greetStr = greetCustomer(userName)
print(greetStr)

//extension learning

extension Int {
    func getSquare() -> Int {
        return self * self
    }

    func isEvenNumber() -> Bool {
        return self % 2 == 0
    }
}
let luckyNumber = 6
print("Square: \(luckyNumber.getSquare())")
print("Is Even? \(luckyNumber.isEvenNumber())")


extension String {
    func makeFormalGreeting() -> String {
        return "Hello, \(self)! Have a Nice Day."
    }
}
let FriendName = "Riya"
print(FriendName.makeFormalGreeting())

//static learning

struct AppConfig {
    static let appName = "jinal Mart"
    static let supportEmail = "help@jinalmart.com"
}
print("Welcome to /(AppConfig.appName)")
print("Contact:/(AppConfig.supportEmail)")


struct TaxCalculator {
    static func calculateGst(amount: Double) -> Double {
        return amount * 0.18
    }
}
 let gstAmount = TaxCalculator.calculateGst(amount:1000)
 print("18% GST: \(gstAmount)")


 //typealias learning

 typealias ScoreBoard = [String: Int]

 func getTopStudentScore(scores: ScoreBoard,studentName: String) -> Int {
    return scores[studentName, default: 0]
 }

 let classScores: ScoreBoard = ["Aarav": 92,"Riya": 88]
 print("Aarav Score: \(getTopStudentScore(scores: classScores,studentName:"Aarav"))")