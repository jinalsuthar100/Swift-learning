// Dictionary

let cartItem: [String:Int] = ["Paneer":90 , "Milk":50 , "Dahi":90]
var totalBill = 0

for (dish, price) in cartItem {
    print("\(dish): \(price)")
    totalBill += price
}


print("Total Payable: ₹\(totalBill)")

// Student Merit card
let studentsMarks:[String: Int] =  ["Nisha" : 90 , "Rina" : 50 , "Neha" : 80]
for(studentsName, marks) in studentsMarks {
    var rank = ""
    
    if marks >= 90 {
        rank = "passed"
    } else {
        rank = "need improvement"
    }
    print("\(studentsName) - marks: \(marks) \(rank)")
}


let contacts: [String:Int] = ["Mummy":1234567810 , "Papa":1087654321 , "Dada":2345678923]
for (name,number) in contacts {
    print("\(name):\(number)")
}

let cafeMenue:[String:Int] = [
    "Tea":20 ,
    "Samosa":40 ,
    "Pizz":100
]

for(dish,price) in cafeMenue {
    print("\(dish):\(price)")
}

let homeItems1: [String: Int] = ["T.v.":25000, "Flowerpot": 500, "Bedsheet":1000]
for(Item2,price) in homeItems1 {
    print("\(Item2):\(price)")
}
