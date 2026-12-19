//Array reduce Method

func calculateCartTotal(itemPrices: [Int]) -> Int {
    return itemPrices.reduce(0) { currentTotal, price in
    return currentTotal + price
    }
}
let groceryPrices = [500, 2000, 500]
    print("Total Bill: \(calculateCartTotal(itemPrices: groceryPrices))")

//Optional Chaining (?.)

let customerName: String? = "Krishna"
let nameLenght = customerName?.count ?? 0
    print("Name letters: \(nameLenght)")


struct DeliveryAddress {
    let cityName: String
}


struct customerProfile {
    let customerName: String
    let address: DeliveryAddress?
}
func getCityName(customer: customerProfile) -> String {
    return customer.address?.cityName ?? "City not added"
}

let firstCustomer = customerProfile(customerName:"Tanishq", address: DeliveryAddress(cityName: "Mumbai"))
let secondCustomer = customerProfile(customerName: "Janesh", address: nil)
    print(getCityName(customer: firstCustomer))
     print(getCityName(customer: secondCustomer))


     //Class Inheritance (class Child: Parent)


class vehicle {
    func getFuelType() -> String {
        return "Uses Petrol & Diesel"
    }
}
class ElectricCar: vehicle {
    override func getFuelType() -> String {
        return "Uses Battery Charging"
    }
}
    let normalBike = vehicle ()
    let myEvCar = ElectricCar()
    print(normalBike.getFuelType())
     print(myEvCar.getFuelType())

 ///Protocol Basics (protocol
 
 protocol Payable {
    func getPaymentSummary (amount: Int) -> String
 }

  struct UpiPayment: Payable {
    func getPaymentSummary(amount: Int) -> String{
        return "Paid \(amount) via UPI."
    }
  }

  let upiOrder = UpiPayment()
    print(upiOrder.getPaymentSummary(amount: 250))


protocol BookTicket {
    func getticketBooking (Booking: String) -> String

    }

struct OnlineBooking: BookTicket {
    func getticketBooking(Booking: String) -> String {
       return "Ticket Booked \(Booking) Ticket Booked"
    }
}
  let TicketOrder = OnlineBooking()
    print(TicketOrder.getticketBooking(Booking: "Online"))