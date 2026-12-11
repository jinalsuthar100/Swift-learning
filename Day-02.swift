import Foundation
print("Hello, World!")


var carSpeed = 40
print("carSpeed", carSpeed)
carSpeed = 50
print("carSpeed", carSpeed)
let earthHeight = 100
print("earthHeight",earthHeight )
//  earthHeight = 200 // Error because let can not be changed. it's constant

var goldPrice = 20000
print("goldPrice", goldPrice)



var greeting = "Hello, Swift!"
print(greeting)
 
 // Integer Learning
var age: Int = 25
print("I am \(age) years old.")
var applePrice: Int = 100
print("Apple Rate \(applePrice)")

// Double Learning
var price : Double = 99.99
print("The price is $\(price).")
var precentage : Double = 95.08
 print("The precentage is $\(precentage)")

// Float learning
var temperature: Float = 36.6
print("The temperature is \(temperature) degrees Celsius.")
var studentMarks: Float = 55.54
  print("The studentMarks is \(studentMarks) precentage")

// Bool Learning
var isLoggedIn: Bool = true
print(isLoggedIn)
var isStudentPassed: Bool = true
  print(isStudentPassed)



// String Learning
 var name: String = "Tanishq"
 print(name)

 // Character Learning
 var grade: Character = "A"
   print(grade)

// Array Learning
var fruits: [String] = ["Apple", "Banana", "Cherry"]
print("Output: \(fruits). huhbubgy fb")
var personName: [String] = ["Ganesha" , "Ramji" , "Krishna"]
print("output: \(personName)")


// Dictionary Learning
var person: [String:Any] = ["name": "Tanishq", "age": 25, "isStudent": true]
print("output: \(person)")
var student: [String:Any] = ["name": "Tanishq", "isStudent": true, "Class": 2]
  print("output: \(student)")


var fruitsBag: [String: Int] = ["Apple":5, "Banana":10, "Cherry":15]
print("output: \(fruitsBag)")
var studentCount: [String:Int] = ["A":50, "B":70, "c":40]
print("output \(studentCount)")

// Set Learning
var uniquenumbers: Set<Int> = [1,2,3,4,5]
print("output: \(uniquenumbers)")
var uniqueNames: Set<String> = ["krishna", "shiva", "radha"]
print("output \(uniqueNames)")
