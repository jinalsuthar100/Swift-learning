// Set learning
var registeredEmails: Set<String> = ["jinal@gmail.com", "riya@gmail.com"]

registeredEmails.insert("janeshl@gmail.com")
registeredEmails.insert("jinal@gmail.com")

print("Total unique users: \(registeredEmails.count)")
print(registeredEmails)

if registeredEmails.contains("jinal@gmail.com") {
    print("jinal@gmail.com")
}


var visitedCities:Set<String> = ["Mumbai" , "Puna" , "Gujrat"]
visitedCities.insert("Mahableshvar")
visitedCities.insert("Shirdi")

print("visitedCities: \(visitedCities.count)")
print(visitedCities)

for cityName in visitedCities {
    print("--------------->>",cityName)
}
let bookshelf = ["English" , "Math" , "Hindi" , "Science"]

var booksCount = 0 
 for bookTitle in bookshelf {
    booksCount += 1
    print("Current book is", bookTitle, " Book count is", booksCount)
 }
/*
current book is: English: 0
current book is: Math: 1
current book is: Hindi: 2
current book is: Science: 3


*/



 for bookTitle in bookshelf {
    if bookTitle == "Hindi" {
         print("Book mil gayi hai: \(bookTitle)")
         break
    }
        print("Check kar rahi hu: \(bookTitle)")
 }

 for floorNumber in 1...5 {
    if floorNumber == 4 {
        continue
    }
    print("hello")
    print("Hi")
    print(floorNumber)
 }
/*

4️⃣ String ke Useful Methods (.isEmpty, .uppercased(), .lowercased())

Apps mein text (String) ko check aur clean karne ke liye yeh methods har roz use hote hain.

💡 2 Real-Life Examples:
Login Form Check (.isEmpty): User ne bina naam likhe "Submit" daba diya toh check karna ki box khaali toh nahi hai.
Coupon Code Match Karna (.uppercased()): User "save50" likhe ya "SAVE50", dono ko capital letters mein badal kar match karna.
Swift Code (Function with Return Type ->):
swift
func isUsernameValid(usernameInput: String) -> Bool {
    if usernameInput.isEmpty {
        return false
    }
    return true
}


let canLogin = isUsernameValid(usernameInput: "")
print("Kya login ho sakta hai? \(canLogin)")   // false
let enteredCoupon = "save50"
let formattedCoupon = enteredCoupon.uppercased()
print("Formatted Coupon: \(formattedCoupon)")    // SAVE50
*/


func isUsernameValid(usernameInput: String) -> Bool {

    if usernameInput.isEmpty {
        return false
    }
    return true
}


let canLogin = isUsernameValid(usernameInput: "")
    print("kya login ho skta hai? \(canLogin)")
let enteredCoupon = "save50"
let formattedCoupon = enteredCoupon.uppercased()
    print("Formatted Coupon: \(formattedCoupon)") 


    func isEmailIdValid(emailIdInput: String) -> Bool {

 if emailIdInput.isEmpty {
    return true 
 }
    return false
 }
  
  let canSignin = isEmailIdValid(emailIdInput:"")
    print("kya signin ho skta h? \(canSignin)")

    //Struct ke Andar Computed Property & mutating fun

    struct BankAccount {
        let accountHolderName: String
        var accountBalance: Double 
        var isZeroBalance: Bool {
             return accountBalance == 0
        }
         mutating func  depositeMoney(amount: Double) ->Double {
        accountBalance += amount 
        return accountBalance
    }  

  }
    var jinalAccount = BankAccount(accountHolderName: "jinal" , accountBalance: 1000)
        let updatedBalance = jinalAccount.depositeMoney(amount: 500)
        print("\(updatedBalance), \(jinalAccount.isZeroBalance)")

        // Class & struct

     class StudentProfile {
        var name: String
        var rollNumber: Int 

       init(stName: String , strollNumber: Int) {
            name = stName
            rollNumber = strollNumber
         }

        func getStudent() -> (name:String , rollNumber:Int){
            return(name , rollNumber)
        }   

     }   
       let stName: String = "neha"
       let strollNumber = 50
     
     let studentsDetails = StudentProfile(stName:stName, strollNumber:strollNumber)

       print(studentsDetails.getStudent())
// Create a Car class and define three properties i.e. carColour, engineCC, carBrand
// and print all properties

 class CarDetails {
    var carColour:String
    var engineCC:String
    var carBrand:String

    init(carColour:String , engineCC:String , carBrand:String){
            self.carColour = carColour
            self.engineCC = engineCC
             self.carBrand = carBrand
    }
    func getcarDetails() -> (carColour:String , engineCC:String , carBrand:String) {
        return(carColour , engineCC , carBrand)
    }  

}
     let carColour:String = "red"
     let engineCC:String = "1000cc"
     let carBrand:String = "maruti"
    let mycardetails = CarDetails (carColour:carColour , engineCC:engineCC , carBrand:carBrand)
     print(mycardetails.getcarDetails())

