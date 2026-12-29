//CodingKeys in Codable

import Foundation

struct AppUser: Codable {
    let fullName: String 
    let mobileNumber: String


    enum CodingKeys: String, CodingKey {
        case fullName = "full_name"
        case mobileNumber = "mobile_number"
    }
}

func getWelcomeLine(jsonText: String) -> String {
    if let data = jsonText.data(using: .utf8),
        let user = try? JSONDecoder().decode(AppUser.self, from: data) {
            return "Welcome, \(user.fullName) (\(user.mobileNumber))"
        }
        return "Invaild Data"
}

let apiJson = """
{"full_name": "jinal Suthar" , "mobile_number": "9876543210"}
"""
print(getWelcomeLine(jsonText: apiJson))


///////////////

struct StoreProduct: Codable {
    let productTitle: String
    let unitPrice: Int

    enum CodingKeys: String, CodingKey {
        case productTitle = "product_title"
        case unitPrice = "unit_price"
    }
}
let itemJson = """
{"product_title": "Green Tea", "unit_price": 150}
"""
if let data = itemJson.data(using: .utf8),
   let product = try? JSONDecoder().decode(StoreProduct.self, from: data) {
    print("\(product.productTitle): ₹\(product.unitPrice)")
}

//Date & DateFormatter (import Foundation)

  func getFormattedTodayDate() -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "dd MMM yyy"
    return formatter.string(from: Date())
  }

  print("Today's Date: \(getFormattedTodayDate())")

  /////////// 
   
  func getCurrentTimeText() -> String {
    let timeFormatter = DateFormatter()
    timeFormatter.dateFormat = "hh:mm a"
    return timeFormatter.string(from: Date())
}

print("Current Time: \(getCurrentTimeText())")   


//enumerated() in for Loop

  func makeNumberdList(items: [String]) -> [String] {
    var resultList: [String] = []
    for (index, itemName) in items.enumerated() {
        resultList.append("\(index + 1). \(itemName)")
    }
    return resultList
  }

  let groceries = ["Milk", "Bread", "Butter"]
  for line in makeNumberdList(items: groceries) {
    print(line)
  }

  ////////
  let winners = ["jinal", "Riya", "Aarav"]
  for (position, winnerName) in winners.enumerated() {
    print("Rank #\(position + 1): \(winnerName)")
  }

  //zip() — 2 Lists ko Ek Saath Pair Karna

  func buildMenuLines(dishes: [String], prices: [Int])-> [String] {
    var menuLines: [String] = []
    for (dish, price) in zip(dishes, prices) {
        menuLines.append("\(dish) - \(price)")
    }
    return menuLines
  }

  let dishNames = ["Tea", "Coffee", "Sandwich"]
  let dishPrices = [20,60,100]
  for row in buildMenuLines(dishes: dishNames, prices: dishPrices) {

    print(row)
  }

  /////////////
  

  let topwinners = ["jinal","Riya","Aarav"]
  for (position, winnerName) in topwinners.enumerated() {
    print("Rank \(position + 1): \(winnerName)")
  }