// struct (Photocopy — Alag Rahega. 

struct NoteCard {
    var messageText: String
}
var firstNote = NoteCard(messageText: "Buy Milk")
var secondNote = (firstNote)
secondNote.messageText = "Buy Tea"
firstNote.messageText = "Buy sugar"

print(firstNote.messageText)
print(secondNote.messageText)


// Class : Same toy
class SharedTask {
    var taskTitle: String
    init(taskTitle: String) {
        self.taskTitle = taskTitle
    }
}

let firstTask = SharedTask(taskTitle: "Clean Room")
let secondTask = firstTask
secondTask.taskTitle = "Wash Car"
secondTask.taskTitle = "Jhadu laga"

print(firstTask.taskTitle)


//enum with Associated Values learning

enum PaymentMode {
    case cash(amount: Int)
    case upi(upiId: String, amount: Int)
}

func getPaymentReceipt(Payment: PaymentMode) -> String {
    switch  Payment {
     case .cash(let amount):
        return "Paid \(amount) in cash."
    case .upi(let upiId, let amount):
       return "Paid \(amount) via UPI (\(upiId))."  
     }
}

print(getPaymentReceipt(Payment: .upi(upiId: "jinal@upi", amount: 500)))

print(getPaymentReceipt(Payment: .cash( amount: 500)))



enum DownloadStatus {
    case success(fileName: String)
    case failed(errorMessage: String)
}

let photoStatus = DownloadStatus.success(fileName: "trip.jpg")
switch photoStatus {
case .success(let fileName):
   print("Download: \(fileName)")
case .failed(let errorMessage):
   print("Error: \(errorMessage)")
 }
 
 
 
 // Array first(where:) :return matching value
 //  contains(where:): return if match return bool value
//
func findFirstExpensiveItem(prices: [Int]) -> Int? {
    return prices.first { price in
        return price > 500 
    }
}

let cartPrices = [120, 450, 750, 900]
 if let expensivePrice = findFirstExpensiveItem(prices: cartPrices) {
    print("First item over 500: \(expensivePrice)")
 }

 let examScores = [78, 92, 28, 65]
 let hasAnyFailure = examScores.contains { score in
        return score < 35
 }
 print ("Koi Fail Hua? \(hasAnyFailure)")


 //private (Data ko Safe Rakhna)

 struct DigitalLocker {
    private let secretPin: Int = 1234

    func verifyPin(enteredPin: Int) -> Bool {
        return enteredPin == secretPin
    }
 }

 let homelocker = DigitalLocker()
 print("Unlocked? \(homelocker.verifyPin(enteredPin: 1234))")
 // print("test---",homelocker.secretPin)  error: 'secretPin' is inaccessible due to 'private' protection level