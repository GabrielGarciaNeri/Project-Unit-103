import UIKit

// Constant Array -> let arrayName = [10, 20, 30] -> let arrayName : Int = [10, 20, 30]

let arrayName : [Int] = [10, 20, 30]
print(arrayName)

//arrayName.append(40)
//print(arrayName)

//Empty array

var emptyArray : [String] = []
var age : [Int] = []
var prices : [Double] = []
var grades : [Float] = []
var isStudent : [Bool] = []


// Accesing Arrays -> The Fruits List
var fruitlist : [String] = ["Apple", "Banana", "Orange", "Mango"]

print("The second fruit is \(fruitlist[1])")

// Accesing the last and first item
print(fruitlist.last!)
print(fruitlist.first!)

// Looping the Array

for fruit in fruitlist {
    print(fruit)
}

for (index, fruit) in fruitlist.enumerated() {
    print("The index is\(index) - The fruit is \(fruit)")
}
// Search an item by its value
print(fruitlist.contains("Banana"))
print(fruitlist.firstIndex(of: "Banana")!)

//remove items by index
fruitlist.remove(at: 1)
print(fruitlist)

// remove all the items
fruitlist.removeAll()
print(fruitlist)


// add one item
fruitlist.append("Pineapple")
print(fruitlist)

// How to add multiple items at once -> Swift array add multiple items
fruitlist += ["Kiwi", "Guava"]
print(fruitlist)

//Sorting in reverse order
let ascendingList = fruitlist.sorted() // in regular order
print(ascendingList)

let descendingList = fruitlist.sorted(by: >) // in reverse
print(descendingList)


let reversedList: () = fruitlist.reverse()
print(reversedList)
