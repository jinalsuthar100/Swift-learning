//Function me Default Parameter Value

func orderTea(teaType:String , sugarSpoon: Int = 1) -> String {
    return "Making \(teaType) with \(sugarSpoon) spoon(s) of sugar"
}
    print(orderTea(teaType: "Masala Chai"))
  print(orderTea(teaType: "Ginger Chai", sugarSpoon: 2))


  func calculateFinalBill(foodPrice: Int , deliveryFee: Int = 50) -> Int {
            return foodPrice + deliveryFee
  }
    print("Normal Bill: \(calculateFinalBill(foodPrice:500))")
    print("free Delivery Bill: \(calculateFinalBill(foodPrice:300 , deliveryFee: 0))") 


    //Array ke Useful Methods (.contains(), .remove(at:), .sorted())


    var shoppinList = ["vegetable" , "Daal" , "Fruit"]
     print("Fruit? \(shoppinList.contains("Fruit"))")
     shoppinList.remove(at: 2)
     print("Updatedlist: \(shoppinList)")

     func sortedScores(studentsScores: [Int]) -> [Int] {
            return studentsScores.sorted()
     }
    let sortedMarks = sortedScores(studentsScores: [60, 80, 55, 100])
        print("Sorted Marks: \(sortedMarks)")


    //Ternary Operator (? :) — 1-Line if / else

    func checkExamResult(markobtained: Int) -> String {
      return markobtained >= 60 ? "Pass": "Fail"
    }

    print("Result: \(checkExamResult(markobtained:70))")
     
    func checkExamResultUsingifelse(markobtained: Int) -> String {
        if markobtained >= 70 {
            return "Pass"
        } else {
            return "Fail"
        } 
    }
    
    print("Result: \(checkExamResultUsingifelse(markobtained:70))")



     func checkExamResult1(markobtained: Int) -> String {
            if markobtained >= 60 {
            return "pass"

            } else if markobtained <= 50 {
                return"second"
            } else {
            return "Fail"
            }
     }
 print(checkExamResult1(markobtained:50))


            
     let cartAmount = 550
     let deliveryMessage = cartAmount <= 600 ? "Free delivery!": "50 deliveryCharge"
      print(deliveryMessage) 

      //Tuples learning


    func getUserprofile() -> (username:String, userage: Int) {
        return("Krishna", 30)
 }
    let profile = getUserprofile()
        print("Name:\(profile.username), Age: \(profile.userage))")



  