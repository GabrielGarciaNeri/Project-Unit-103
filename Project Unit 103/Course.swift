//
//  Course.swift
//  Project Unit 103


import SwiftUI
import Foundation

class CourseManager: ObservableObject {
    @Published var students: [StudentModel] = [
        StudentModel(name: "Alice", grades: [85, 90, 78]),
        StudentModel(name: "Bob", grades: [92, 88, 95]),
        StudentModel(name: "Charlie", grades: [60, 70, 65]),
        StudentModel(name: "David", grades: [75, 80, 90]),
        StudentModel(name: "Eve", grades: [95, 90, 85])
    ]

    func addStudent(name: String, gradesText: String) {
        let gradeStrings = gradesText.split(separator: ",")
        let grades = gradeStrings.compactMap { Int($0.trimmingCharacters(in: .whitespaces)) }
        let student = StudentModel(name: name, grades: grades)
        students.append(student)
    }

    func removeStudent(at offsets: IndexSet) {
        students.remove(atOffsets: offsets)
    }

    var courseAverage: Double {
        guard !students.isEmpty else { return 0.0 }
        let total = students.map { $0.average }.reduce(0.0, +) 
        return total / Double(students.count)
    }

    func sortByName() {
        students.sort { $0.name.localizedCompare($1.name) == .orderedAscending }
    }

    func sortByAverage() {
        students.sort { $0.average > $1.average }
    }
}


