//
//  Example0.swift
//  learnSwiftUI
//
//  Created by Vasu Nageshri on 18/01/26.
//

import SwiftUI

// Using Switch

struct Example0: View {
    @State private var isDarkMode = false
    @State private var showSheet = false
    var body: some View {
        VStack {
            HStack{
                Text("Dark Mode")
                    .foregroundStyle(isDarkMode ? .white : .black)
                    .font(.title)
                    .bold()
                
                Spacer()
                
                Toggle("", isOn: $isDarkMode)
                    .labelsHidden()
                    .padding()
                    
            }
            .padding()
            
            Button("Open Bottom Sheet") {
                showSheet.toggle()
            }
            
            Spacer()
        }
        .background(isDarkMode ? Color.black : Color.white)
        .sheet(isPresented: $showSheet) {
            ModelView(isDarkMode: $isDarkMode, dismiss: $showSheet)
                .presentationDetents([.medium])
        }
    }
}

struct ModelView: View {
    @Binding var isDarkMode: Bool
    @Binding var dismiss: Bool
//    @Environment(\.dismiss) var dismiss
    var body: some View {
        VStack(spacing:24) {
            HStack{
                Text("Dark Mode")
                    .foregroundStyle(.black)
                    .font(.title)
                    .bold()
                
                Spacer()
                
                Toggle("", isOn: $isDarkMode)
                    .labelsHidden()
                    .padding()
            }
            .padding()
            
            Button("Close") {
                dismiss.toggle()
            }

        }
    }
}

#Preview {
    Example0()
}
