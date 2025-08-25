//
//  ContentView.swift
//  Lgt
//
//  Created by Mariam Joglidze on 25.08.25.
//

import SwiftUI

struct SimpleColorToggleStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button(action: {
            configuration.isOn.toggle()
        }) {
            Text(configuration.isOn ? "On" : "Off")
                .foregroundColor(.white)
                .padding(.vertical, 14)
                .padding(.horizontal, 18)
                .background(configuration.isOn ? Color.green : Color.gray)
                .cornerRadius(10)
        }
    }
}

struct ContentView: View {
    @State private var toggleValue = false
    
    var body: some View {
        ZStack {
            (toggleValue ? Color.black : Color.white)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Toggle("Change mode", isOn: $toggleValue)
                    .toggleStyle(SimpleColorToggleStyle())
                
                Text(toggleValue ? "Dark Mode" : "Light Mode")
                    .font(.title)
                    .foregroundColor(toggleValue ? .white : .black)
            }
            .padding()
        }
    }
}

#Preview {
    ContentView()
}

