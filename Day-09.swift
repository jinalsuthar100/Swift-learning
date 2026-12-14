
// struct
struct schoolidcard {
    let studentName:String
    let rollNumber: Double
    func getStudentDetails() -> String {
        return "\(studentName) \(rollNumber)"
    }      
}
let studentCard = schoolidcard(studentName:"Tanishq", rollNumber:35)
    print(studentCard.getStudentDetails())

struct product {
    let productName: String
    let productprice: Double
    func getFormattedpriceTag() -> String {
    return "\(productName) \(productprice)"

    }
}
 let mobile = product(productName:"Vivo" , productprice: 2500)
  print(mobile.getFormattedpriceTag()) 


var studentName:[String] = ["Rina" , "Tina" , "Mira"]
 studentName.append("Neha")
 print("output:\(studentName)")
 studentName.append(contentsOf:["sneha" , "mina"])


 var person: [String] = ["Tanishq", "Tanu" , "Tanish"]
print("output: \(person)")
person.append("janesh")
print("\(person)")

//Guard let learning

func checkMetroEntry(ticketNumber: String?) -> String {
    guard let vaildTicket = ticketNumber else {
        return "Ticket nahi hai entry nhi milegi!"
    }
    return "Welcome! Ticket '\(vaildTicket)'verify ho gaya hai"
}
let entryStatus = checkMetroEntry(ticketNumber: "MT-405")
    print(entryStatus)



 func checkMetroEntry2(ticketNumber: String?) -> String {
    if let vaildTicket = ticketNumber {
        return "Welcome! Ticket '\(vaildTicket)'verify ho gaya hai"
    }
     return "Ticket nahi hai entry nhi milegi!"
 }
let entryStatus2 = checkMetroEntry2(ticketNumber: "MT-405")
    print(entryStatus2)

    struct CoffeOrder {
        let coffeName: String
        let numberOfcoffe: Int
        let coffePrice: Int

        func getCoffeAmount() -> Int {
            return numberOfcoffe * coffePrice 
        }
    }
    let morningOrder = CoffeOrder(coffeName:"coldcoffe",numberOfcoffe: 05, coffePrice:200 )
     print("\(morningOrder.coffeName) Total\(morningOrder.getCoffeAmount())")
  


