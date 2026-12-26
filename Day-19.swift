//Comparable (< aur .sorted() for Structs)

struct Product: Comparable {
    let productName: String 
    let productPrice: Int

    static func < (lhs: Product, rhs: Product) -> Bool {
        return lhs.productPrice < rhs.productPrice
    }
}

func sortProductsByPrice(products:[Product]) -> [Product] {
    return products.sorted()
}

let phone = Product(productName: "Phone", productPrice: 15000)
let earbuds = Product(productName: "Earbuds", productPrice: 2000)
print("IS EARBUDS cheaper? \(earbuds < phone)")
///////////
struct ExamScore: Comparable {
    let studentName: String
    let markScored: Int

    static func < (lhs: ExamScore, rhs: ExamScore) -> Bool {
        return lhs.markScored < rhs.markScored
    }
}

let jinalScore = ExamScore(studentName: "jinal", markScored: 92)
let riyaScore = ExamScore(studentName: "riya", markScored: 85)
print("riya scored less than jinal? \(riyaScore < jinalScore)")


//Hashable (struct ko Set ya Dictionary me Use Karna)

struct BusSeat: Hashable {
    let busNumber: String
    let seatNumber: Int
}

func countUniqueSeats(seats: [BusSeat]) -> Int {
    let uniqueSeats = Set(seats)
    return uniqueSeats.count
}

let bookedSeats = [
    BusSeat(busNumber: "A1", seatNumber: 12), 
    BusSeat(busNumber: "A1", seatNumber: 12), 
    BusSeat(busNumber: "A1", seatNumber: 15) 
]
print("Unique Seats: \(countUniqueSeats(seats: bookedSeats))")
////
struct BookInfo: Hashable {
    let bookTitle: String 
}

let libraryStock: [BookInfo: Int] = [
    BookInfo(bookTitle: "Swift Basics"): 5,
    BookInfo(bookTitle: "ios Guide"): 3,
]
print("Swift Basics Copies: \(libraryStock[BookInfo(bookTitle: "Swift Basics")] ?? 0)")

//Result<Success, Failure> Type

enum OrderError: Error {
    case shopClosed
}

func placeFoodOrder(isShopOpen: Bool) -> Result<String, OrderError> {
    if isShopOpen {
        return .success("Oreder confirmed! Arriving in 20 mins.")
    } else {
        return .failure(.shopClosed)
    }
}
switch placeFoodOrder(isShopOpen: true) {
    case .success(let message):
      print(message)
    case .failure:
     print("Sorry, shop is closed right now.")
}
/////
enum AgeError: Error {
    case underAge
}

func checkTicketEligibility(userAge: Int) -> Result<Int, AgeError> {
    if userAge >= 18 {
        return .success(userAge)
    } else {
        return .failure(.underAge)
    }
}
 switch checkTicketEligibility(userAge: 16) {
    case .success(let validAge):
        print("Allowed! Age: \(validAge)")
    case .failure:
       print("Not allowed, age must be 18+.")
 }

 //Protocol Extension (Default Method Dena)

 protocol Greetable {
    var personName: String {get}
 }

 extension Greetable {
    func getWelcomeMessage() -> String {
        return "Namste, \(personName)!"
    }
 }

struct Customer: Greetable {
    let personName: String
}
 
 let firstCustomer = Customer(personName: "jinal")
 print(firstCustomer.getWelcomeMessage())

 /////
 protocol Billable {
    var basePrice: Int {get}
 }

 extension Billable {
    func getPriceLabel() -> String {
        return "Price: \(basePrice)"
    }
 } 
  
  struct SnackeItem: Billable {
    let basePrice: Int
  }
 let samosa = SnackeItem(basePrice:30)
 print(samosa.getPriceLabel())





