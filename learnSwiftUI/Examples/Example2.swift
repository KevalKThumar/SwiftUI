//
//  Example2.swift
//  learnSwiftUI
//
//  Created by Vasu Nageshri on 18/01/26.
//

import SwiftUI

// ObservableObject, @Published, @StateObject, @ObservedObject


final class IncremantValue: ObservableObject {
    @Published var count:Int = 0
    
    func increment() {
        count += 1
    }
    
    func decrement() {
        count -= 1
    }
    
    func reset() {
        count = 0
    }
}

struct MainView: View {
    @StateObject var vm = IncremantValue()
    @State private var number = 0
    var body: some View {
        Text("Random Number: \(number)")
            .font(.title)
            .padding()
        
        Button {
            number = Int.random(in: 1...100)
        } label: {
            Text("Generate Random Number")
                .font(.title)
                .padding(12)
        }
        
        Divider()
            .frame(height: 2)
        
        Text("Count in MainView: \(vm.count)")
            .font(.title)
            .padding()
        
        Divider()
            .frame(height: 2)
        
        Example2ContentView1(vm: vm)
        
        Divider()
            .frame(height: 2)
        
        IncremantValueView(vm: vm)
    }
}

struct Example2ContentView1: View {
    @ObservedObject var vm: IncremantValue
    var body: some View {
        VStack {
            Text("Count: \(vm.count)")
                .font(.title)
                .padding()
        }
    }
}

struct IncremantValueView: View {
    @ObservedObject  var vm: IncremantValue
    var body: some View {
        HStack(spacing: 20) {
            Button {
                vm.decrement()
                
            } label: {
                Text("-")
                    .frame(width: 150, height: 38)
                    .font(.title)
            }
            .buttonStyle(.bordered)
            
            
            Button {
                vm.increment()
                
            } label: {
                Text("+")
                    .frame(width: 150, height: 38)
                    .font(.title)
            }
            .buttonStyle(.bordered)
        }
        Button {
            vm.reset()
            
        } label: {
            Text("Reset")
                .frame(width: 320, height: 38)
                .font(.title)
        }
        .buttonStyle(.bordered)
    }
}

#Preview {
    MainView()
}
