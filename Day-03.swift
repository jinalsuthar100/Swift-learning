//String interpolation learning
let name = "jimmy"
 let age = 25
 print("\(name)\(age)")
 let fruit = "Mango"
let price = 100
print("\(fruit) \(price)")

// // Operators learning
 let jimmyMarks = 100
 let janeshMarks = 70
 print(jimmyMarks + janeshMarks)
 print(jimmyMarks - janeshMarks)
 print(jimmyMarks * janeshMarks)

 print(jimmyMarks / janeshMarks)
 print(jimmyMarks % janeshMarks)
 print(jimmyMarks > janeshMarks)
 print(jimmyMarks == janeshMarks)

// Optional learning
var boxIteams: Int? = nil
boxIteams = 10
print(boxIteams ?? -1)
var flowerCount: Int? = nil
flowerCount = 50
print(flowerCount ?? -5)

var cityName: String? = nil

cityName = "mumbai"
print(cityName ?? "comingsoon")

var babyGender: String? = nil
    babyGender = "Boy"
    print(babyGender ?? "comingsoon")


if let city = cityName{
    print(city)
}

// If/else learning

let marks = 100
if  marks >= 50 {
    print("A Grade")
} 
let attendance = 100
if attendance <= 20{
    print("A Grade")
}



let mobileCoverColor = "White"

if mobileCoverColor == "RED" {
    print(true)
} else {
    print(false)
}
let tshirtColour = "Orange"

if tshirtColour == "Black"{
print(true)
} else {
    print(false)
}

// x > 44 && x < 60 {
//      here print 2nd division
// }
let sunRiseDirection = "East"

if sunRiseDirection == "West" {
    print("Sun rise from East")
} else {
    print("Sun rise from West")
}
let thisMonthIs = "December" 

if thisMonthIs == "November" {
        print("this month is December")

} else {
    print("this month is November")
}

let isSchoolOpen = false
if isSchoolOpen == false {
    print("School is open today")
} else {
    print("School is close today")
}

let isShopOpen = true
if isShopOpen == true{
    print("Shop is open today")
} else {
    print("Shop is close today")
}
let booksInCupboard = 3 // Kitni books he cupboard me
// Cupboard is full is books are 7
if booksInCupboard <= 7 {
   
    print("cupboard has some space")

   } else {
        print("cupboard is full")
    }

let studentInClassroom = 50
if studentInClassroom >= 35 {
    print("classroom has some space")

} else {
    print("classroom has full")
}


// //For loop learning

// for i in 1...5{
//     print("Number:\(i)")
// }
let fruits = ["Apple", "Banana","Mango"]
 for fruit in fruits {
    print(fruit)
   }

for busNumber in 10...15 {
    print("jimmycount: \(busNumber)")
}
let fruitsBag:[String: Int ] = ["Apple":50 , "Banana":20 ,"Mango":10]
 print("output: \(fruitsBag)")

 let summerFruitsBag:[String: Int ] = ["Apple":50 , "Banana":20 ,"Mango":10]
   for (fruitName, fruitCount) in summerFruitsBag {
    print(" \(fruitName) -> \(fruitCount)")
   }

 let buildingNames = ["Shivkripa" , "Omtrimurti" , "Hiralgreen"]
  for buildingname in buildingNames {
    print((buildingname))
  }
   
 // While loop learning
 var count = 1
 while count <= 5 {
     print("Count: \(count)")
     count += 1
}

var busCount = 10
while busCount <= 15 {
    print("busCount: \(busCount)")
    busCount += 1
}


