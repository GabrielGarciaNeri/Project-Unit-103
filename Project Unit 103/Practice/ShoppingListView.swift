//
//  ShoppingListView.swift
//  Project Unit 103
//
//  Created by Jr . on 8/26/25.
//

import SwiftUI

struct ShoppingListView: View {
    @State private var items: [String] = ["Eggs", "Orange", "Apples"]
    @State private var newItem: String = ""
    
    var body: some View {
        NavigationStack {
            VStack(){
                Text("Shopping List")
                
                List {
                    ForEach(items, id: \.self) { item in
                        Text(item)
                    }
                }
                
                HStack {
                    TextField("New Item", text: $newItem) {}
                    
                    Spacer()
                    
                    Button(action: {
                        items.append(newItem)
                        newItem = "" //Reverts back to being blank
                    }) {
                        Text("Add Item")
                    }.disabled(newItem.isEmpty)
                }
                .padding()
            }
            .toolbar() {
                Menu {
                    Button("Sort A-Z"){
                        items.sort()
                    }
                    Button("Reverse order"){
                        items.reverse()
                    }
                }label:{
                    Image(systemName: "arrow.up.arrow.down.circle")
                }
            }
        }
    }
}


#Preview {
    ShoppingListView()
}
