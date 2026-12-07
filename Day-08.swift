func calculateFnalBill(itemPrice: Double, taxAmount:Double) -> Double {
    let finalAmount: Double = itemPrice + taxAmount
    return finalAmount
}
let restaurntBill = calculateFnalBill(itemPrice: 500 , taxAmount: 25)
    print("Total Bill: \(restaurntBill)")

var fruits: [String] = ["Apple", "Banana", "Cherry"]
fruits.append("Mango")//single
fruits.append(contentsOf: ["fruit1","fruit2", "fruit3"])// multiple items

print("Output: \(fruits)....  fb")
print(fruits.count)

print(fruits.contains("Mango"))

print(fruits.contains("grapes"))

fruits.remove(at: 0)
print(fruits)

// Optional(?) & Optional Throw 
 let middleName: String? = nil
 let displayMiddleName = middleName ?? "Not provided"
    print("Middle Name: \(displayMiddleName)")

// If let ka Example
let appliedCoupenCode: String? = "DIWALI20"
 if let valiCoupen = appliedCoupenCode {
    print("Badhai ho! Coupen '\(valiCoupen)'lag gaya hai")
 } else {
    print("Koi coupen apply nhi hua hai")
 }
