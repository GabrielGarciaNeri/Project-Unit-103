import UIKit

import Foundation


class Student {
    let name: String
    let age: Int
    private var grades: [Int]
    
    init(name: String, age: Int, grades: [Int]) {
        self.name = name
        self.age = age
        self.grades = grades
    }
    
    func averageGrade() -> Double {
        guard !grades.isEmpty else { return 0.0 }
        return Double(grades.reduce(0, +)) / Double(grades.count)
    }
    
    func isPassing() -> Bool {
        return averageGrade() >= 60
    }
    
    func printInfo() {
        print("Student: \(name)")
        print(String(format: "Average: %.2f", averageGrade()))
        print("Status: \(isPassing() ? "Passing" : "Failing")\n")
    }
}


class Course {
    private var students: [Student] = []
    
    func addStudent(_ student: Student) {
        students.append(student)
    }
    
    func courseAverage() -> Double {
        guard !students.isEmpty else { return 0.0 }
        return students.reduce(0.0) { $0 + $1.averageGrade() } / Double(students.count)
    }
    
    func printCourseReport() {
        for student in students {
            student.printInfo()
        }
        print(String(format: "Course Average: %.2f", courseAverage()))
    }
}


let alice = Student(name: "Alice", age: 20, grades: [80, 90, 83])
let bob = Student(name: "Bob", age: 21, grades: [92, 89, 94])
let charlie = Student(name: "Charlie", age: 22, grades: [50, 55, 58])

let course = Course()
course.addStudent(alice)
course.addStudent(bob)
course.addStudent(charlie)

course.printCourseReport() 
