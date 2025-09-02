//
//  StudentGrades.swift
//  Project Unit 103


import SwiftUI

struct Student: Identifiable {
    let id = UUID()
    var name: String
    var grade: Double
}

struct GradeView: View {
    @State private var students: [Student] = [
        Student(name: "Alice", grade: 95),
        Student(name: "Bob", grade: 88)
    ]
    
    @State private var nameInput = ""
    @State private var gradeInput = ""
    @State private var isAscending = true

    var courseAverage: Double {
        let total = students.reduce(0) { $0 + $1.grade }
        return students.isEmpty ? 0.0 : total / Double(students.count)
    }

    var body: some View {
        NavigationView {
            VStack {
                Text("Student Grades")
                    .font(.largeTitle)
                    .foregroundColor(.blue)
                
                Text("Average Grade: \(courseAverage, specifier: "%.1f")")
                    .foregroundColor(.gray)
                    .padding(.bottom)

                List {
                    ForEach(sortedStudents) { student in
                        Text("\(student.name) - \(Int(student.grade))")
                    }
                }

                HStack {
                    TextField("Student Name", text: $nameInput)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .frame(width: 140)
                    
                    TextField("Grade", text: $gradeInput)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                        .frame(width: 70)
                        .keyboardType(.decimalPad)
                    
                    Button(action: addStudent) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                            .foregroundColor(.blue)
                    }
                }
                .padding()

            }
            .navigationBarTitle("GradeBook", displayMode: .inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        isAscending.toggle()
                    } label: {
                        Image(systemName: "arrow.up.arrow.down.circle")
                            .font(.title2)
                    }
                }
            }
        }
    }

    var sortedStudents: [Student] {
        students.sorted {
            isAscending ? $0.grade < $1.grade : $0.grade > $1.grade
        }
    }

    func addStudent() {
        guard !nameInput.isEmpty,
              let grade = Double(gradeInput),
              grade >= 0, grade <= 100 else { return }

        let newStudent = Student(name: nameInput, grade: grade)
        students.append(newStudent)
        nameInput = ""
        gradeInput = ""
    }
}
#Preview {
    GradeView()
}


