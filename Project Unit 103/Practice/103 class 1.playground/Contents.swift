import UIKit

var greeting = "Hello, playground"

var array = [1, 2, 3, 4, 5];

array.remove(at: 3)

if (array.contains(4)){
    print(true)
}else {
    print(false)
}

var countriesAndCapitals: [String: String] = [
    "France": "Paris",
    "Italy": "Rome",
    "Spain": "Madrid",
    "Germany": "Berlin",
    "Japan": "Tokyo"
]

countriesAndCapitals["Brazil"] = "Brasilia"

print(countriesAndCapitals)


var colors: Set<String> = ["red", "green", "blue"]
colors.insert("yellow")
colors.remove("green")
print(colors)

// ASSIGNMENT 1 - CLASS 1


var studentNames: [String] = ["Alice", "Bob", "Charlie", "David", "Eve"]

let studentGrade: [String: [Int]] = [
    "Alice": [88, 92, 85],
    "Bob": [95, 89, 93],
    "Charlie": [78, 82, 79],
    "David": [91, 94, 90],
    "Eve": [84, 87, 81],
]

print("Student Record Summary: \n")
for (name, grades) in studentGrade {
    print("Student: \(name) ")
    print("Grades: \(grades)")
    
    let averageGrade = Double(grades.reduce(0, +)) / Double(grades.count)
    print(String(format: "Average Grade: %.2f\n", averageGrade))
}

// Get student with the greatest average

var topStudent: (name: String, average: Double) = ("", 0.0)

for (name, grades) in studentGrade {
    let averageGrade = Double(grades.reduce(0, +)) / Double(grades.count)
    if averageGrade > topStudent.average {
        topStudent = (name, averageGrade)
    }
}

