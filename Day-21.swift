//Failable Initializer (init?)

struct CouponCode {
    let codeText: String 

    init?(enteredCode: String) {
        if enteredCode.count < 4 {
            return nil
        }
        self.codeText = enteredCode
    }
}

if let validCoupon = CouponCode(enteredCode: "SAVE50") {
    print("Coupon applied: \(validCoupon.codeText)")
} else {
    print("Invalid coupon code!")
}

func applyCoupon(code: String) -> String {
    guard let validCoupon = CouponCode(enteredCode: code) else {
        return "Invalid Coupon Code"
    }
    return "Coupon applied: \(validCoupon.codeText)"
}

print(applyCoupon(code: "SAVE50"))

// Agar nil nahi hai, toh unwrappedValue yahan ke neeche poore scope me use kar sakte ho
print(unwrappedValue)

////////

struct MovieTicket {
    let ticketPrice: Int

    init?(price: Int) {
        if price <= 0 {
            return nil
        }

        self.ticketPrice = price
    }

    func getPriceWithTax() -> Int {
        return ticketPrice + 20
    }
}
if let myTicket = MovieTicket(price: 200) {
    print("Total Ticket Cost: \(myTicket.getPriceWithTax())")
}

//////////
struct PinCode {
    let pinCount: Int 

    init?(count: Int) {
        if count <= 6 {
            return nil
        }
        self.pinCount = count
    }

    func getPinCount() -> Int {
        return pinCount + 6
         }   
    }

    if let myPinCode = PinCode(count: 7) {
      print("Pincode: \(myPinCode.getPinCount())")
    } else {
        print("Invalid Pincode")
    }

    //defer (Sabse End me Chalne Wala Kaam)

func useAtmMachine(enteredPin: Int) -> String {
    print("1. ATM card inserted.")
    defer {
        print("3. Please collect your ATM card")
    }

    if enteredPin != 12356 {
        return "2. Wrong PIN!"
}
   return "2. Cash WithDrawn Successfully"
}

print(useAtmMachine(enteredPin: 12356))

///////

func cleanKitchen(hasSoap: Bool) -> String {
    print("Entered Kitchen.")
    defer {
        print("Switched off the Kitchen light.")
    }

    if !hasSoap {
        return " No soap found, coming back!"
    }

    return "Kitchen is sparkling clean!"
}
print(cleanKitchen(hasSoap: false))

//subscript Basics ([ ] Brackets)