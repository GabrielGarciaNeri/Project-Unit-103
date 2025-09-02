//
//  Binding.swift
//  Project Unit 103
//
//  Created by Jr . on 8/29/25.
//

import SwiftUI
//parent view
struct SwitchView: View {
    
    @State private var ison = false
    
    var body: some View {
        VStack {
            Text(ison ? "Swicth is on" : "Switch is off")
            
            ToggleView(ison: $ison)
        }
    }
}

// child view
struct ToggleView: View {
    
    @Binding var ison: Bool
    
    var body: some View {
        Toggle ("Switch", isOn: $ison)
            .padding()
        
       
    }
}


#Preview {
    //NameView()
    SwitchView()
}
