// Set learning
var registeredEmails: Set<String> = ["jinal@gmail.com", "riya@gmail.com"]

registeredEmails.insert("janeshl@gmail.com")
registeredEmails.insert("jinal@gmail.com")

print("Total unique users: \(registeredEmails.count)")
print(registeredEmails)

if registeredEmails.contains("jinal@gmail.com") {
    print("jinal@gmail.com")
}

let bookshelf = ["English" , "Math" , "Hindi" , "Science"]

var booksCount = 0 
 for bookTitle in bookshelf {
    booksCount += 1
    print("Current book is", bookTitle, " Book count is", booksCount)
 }
/*
current book is: English: 0
current book is: Math: 1
current book is: Hindi: 2
current book is: Science: 3


*/



 for bookTitle in bookshelf {
    if bookTitle == "Hindi" {
         print("Book mil gayi hai: \(bookTitle)")
         break
    }
        print("Check kar rahi hu: \(bookTitle)")
 }

 for floorNumber in 1...5 {
    if floorNumber == 4 {
        continue
    }
    print("hello")
    print("Hi")
    print(floorNumber)
 }