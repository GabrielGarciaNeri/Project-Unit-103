
import SwiftUI
import Foundation


class StudentModel: Identifiable, ObservableObject {
    let id = UUID()
    @Published var name: String
    @Published var grades: [Int]

    init(name: String, grades: [Int]) {
        self.name = name
        self.grades = grades
    }

    var average: Double {
        guard !grades.isEmpty else { return 0.0 }
        return Double(grades.reduce(0, +)) / Double(grades.count)
    }

    var isPassing: Bool {
        average >= 60.0
        }
    }
//at the momment i still havent added an error message for trying to add a grade without student name

    struct ContentsView: View {
        @StateObject private var course = CourseManager()
        @State private var nameInput = ""
        @State private var gradesInput = ""
        @State private var sortOption = "Name"

        var body: some View {
            NavigationView {
                VStack {
                    Form {
                        Section(header: Text("Add Student")) {
                            TextField("Name", text: $nameInput)
                            TextField("Grades (comma-separated)", text: $gradesInput)
                            Button("Add") {
                                course.addStudent(name: nameInput, gradesText: gradesInput)
                                nameInput = ""
                                gradesInput = ""
                            }
                        }

                        Section(header: Text("Sort Options")) {
                            Picker("Sort by", selection: $sortOption) {
                                Text("Name").tag("Name")
                                Text("Average").tag("Average")
                            }
                            .pickerStyle(SegmentedPickerStyle())
                            .onChange(of: sortOption) {
                                if sortOption == "Name" {
                                    course.sortByName()
                                } else {
                                    course.sortByAverage()
                                }
                            }
                        }

                        Section(header: Text("Students")) {
                            List {
                                ForEach(course.students) { student in
                                    VStack(alignment: .leading) {
                                        Text(student.name).font(.headline)
                                        Text("Average: \(student.average, specifier: "%.2f") (\(student.isPassing ? "Passing" : "Failing"))")
                                            .font(.subheadline)
                                    }
                                }
                                .onDelete(perform: course.removeStudent) //still havent added a delete button
                            }
                        }

                        Section(header: Text("Course Average")) {
                            Text("\(course.courseAverage, specifier: "%.2f")")
                        }
                    }
                }
                .navigationTitle("Student Manager")
            }
    }
}

#Preview {
    ContentsView()
}
