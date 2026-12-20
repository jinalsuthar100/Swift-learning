//Equatable (2 Structs ko == se Compare Karna)

struct GroceryItem: Equatable {
    let itemName: String
    let itemPrice: Int
}

func areSameItems(firstItem: GroceryItem, secondItem: GroceryItem) -> Bool {
    return firstItem == secondItem
}


let milkPackA = GroceryItem(itemName: "Milk", itemPrice: 60)
let milkPackB = GroceryItem(itemName: "Milk", itemPrice: 60)
print("Same item? \(areSameItems(firstItem: milkPackA, secondItem: milkPackB))")
/////

struct CosmeticItem: Equatable {
    let itemName: String
    let itemPrice: Int
}

func areItems(firstItem: CosmeticItem, secondItem: CosmeticItem) -> Bool {
    return firstItem == secondItem
}
let bangleRed = CosmeticItem(itemName: "BangleRed", itemPrice: 100)
let bangleOrange = CosmeticItem(itemName: "BangleOrange", itemPrice: 200)
print("Same Item? \(areItems(firstItem: bangleRed, secondItem: bangleOrange))")
/////
/// 
struct CityPin: Equatable {
    let cityName: String
    let pinCode: Int
}

let homePin = CityPin(cityName: "Mumbai", pinCode: 400001)
let workPin = CityPin(cityName: "Pune", pinCode: 411001)
print("Same city & pin? \(homePin == workPin)")

//Array compactMap (nil ko Clean Karna)

func extractValidNumbers(rawInputs: [String]) -> [Int] {
    return rawInputs.compactMap { text in
        return Int(text)
    }
}

let userAges = ["25", "abc", "30", "hello", "18"]
print("Valid Ages: \(extractValidNumbers(rawInputs: userAges))")


let guestResponses: [String?] = ["jinal", nil, "Riya", nil, "Aarav"]
let confirmedGuests = guestResponses.compactMap { guestName in
        return guestName
}
print("Confirmed Guests: \(confirmedGuests)")

func getFirstItem<T>(itemList: [T]) -> T? {
    return itemList.first
}

print(getFirstItem(itemList: [10, 50, 30]) ?? 0)
print(getFirstItem(itemList: ["Tea", "Cofffe"]) ?? "")


func formatBadge<T>(value: T) -> String {
    return "Badge: [\(value)]"
}

print(formatBadge(value: 105))
print(formatBadge(value: "Winner"))

//Codable & JSON Basics (import Foundation ke saath)

import Foundation

struct UserProfile: Codable {
    let userName: String
    let userAge: Int
}

func convertProfileToJson(profile: UserProfile) -> String {
    let encoder = JSONEncoder()
    if let jsonData = try? encoder.encode(profile),
      let jsonString = String(data: jsonData, encoding: .utf8) {
        return jsonString
      }
    return "Faild to convert"
}

let jinalProfile = UserProfile(userName: "jinal", userAge: 24)
print(convertProfileToJson(profile: jinalProfile))



/////////

let receivedJson = """
{"userName":"Riya","userAge":22}
"""

if let jsonData = receivedJson.data(using: .utf8),
    let decodedUser = try? JSONDecoder().decode(UserProfile.self, from: jsonData) {
        print("Decoded Name: \(decodedUser.userName), Age: \(decodedUser.userAge)")
    }