let jhonMarks = 45 

if jhonMarks > 60 { 
    print("First division") 

 } else if  jhonMarks > 44 && jhonMarks < 60 {
    print("Second division")

 } else if jhonMarks > 33 && jhonMarks < 44 {
    print("Third division")

 } else {
    print("Fail")

 }
let temperature = 35

if temperature > 30 {
    print("hot")

} else if temperature < 15 {
    print("cold")
}

 let batteryPrecentage = 50
 if batteryPrecentage >= 90 {
    print("Battery is full")
 } else if batteryPrecentage >= 10 {
    print("Battery is full")
 }

 let trafficSignle = "Red"
 if trafficSignle == "Yellow" {
   print("ready")
  } else if trafficSignle == "Green" {
      print("Go")
   } else if trafficSignle == "Red" {
      print("Stop")
   } else {
      print("lots signal")
   }
  switch trafficSignle {
   case "Yellow":
   print("Ready")
     case "Red":
   print("Stop")
   case "Green":
   print("Go")
 default:
 print("wrongSignle" )
  }
