// Logical Operators learning

// && operator 
let hasTicket = true
let hasId = true
if hasTicket && hasId {
    print("Ander aa skate ho")
} else {
    print("Entry nhi milegi")
}
let hasStudentCard = true
let hasStudentId = true
if hasStudentCard && hasStudentId {
        print("Student come in Exam hall")
} else {
    print("Student not come in examhall")

}
let hasGasMainknob = true
let hasGasStoveknob = false
if hasGasMainknob && hasGasStoveknob {
    print("gas chalu ho skta hai")

} else {
    print("gas chalu nhi ho skta ")
}

// OR || Operator 
let isSunday = false
let isHoliday = true
if isSunday || isHoliday {
    print("aaj aaram karo")

} else {
    print("kaam pe jao")
}

let isTapOpen = true
let isTapClose = false
if isTapOpen || isTapClose {
    print("water supply")
} else{
    print("water not supply")
}

let hasUmbrella = false
let hasRaincoat = true
if hasUmbrella || hasRaincoat {
    print("baarish me nhi ja skte")

} else {
    print("baarish me ja skte hai")
}

// ! NOT operator
let isRaining = false
if !isRaining {
    print("baarish nahi ho rhi hai , bahar chalte hai")
}

let isRedlight = true
if !isRedlight {
    print("nahi ja skte")
} 

let isCarEmpty = false
if !isCarEmpty {
    print("you can wash")
} else {
    print("car start")
}
// Switch learning
let day = "Monday"
switch day {
case "Monday":
    print("week ka phla din")
case "Saturday" , "Sunday":
    print("weekend hai") 
default:
    print("normal working day hai")
  }

  if day == "Monday" {
    print("week ka phla din")
  } else if day == "Saturday" && day == "Sunday" {
    print("weekend hai")
  } else {
    print("normal working day hai") 
  }


// Loop Learning
let pushCounterArray: [Int] = [1,2,3,4,5]

for number in pushCounterArray {
    print("Number", number)
}
for number in 1...5 {
    print("push-up number:\(number)")
}

for number in 1..<5 {
    print("go push-up number:\(number)")
}

let friends: [String] = ["Riya" , "Sita" , "Gita"]
for friend in friends {
    print("Hello \(friend)")
}

let fruitsBag: [String:Int] = ["Mango":6 , "Apple":8, "Orange":2 ]
for fruitBag in fruitsBag {
    print("fruit \(fruitBag.key) - \(fruitBag.value)")
}
// Second way
 for (fruit, count) in fruitsBag {
    print(fruit, count)
 }

 