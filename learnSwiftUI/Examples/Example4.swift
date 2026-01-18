//
//  Example4.swift
//  learnSwiftUI
//
//  Created by Vasu Nageshri on 18/01/26.
//

import SwiftUI

struct Item: Identifiable {
    let id = UUID()
    let name: String
    let price: Double
}

final class CartManagerViewModel: ObservableObject {
    @Published var items: [Item] = []
    
    var totalPrice: Double {
        items.reduce(0) { $0 + $1.price }
    }
    
    func addItem(_ item: Item) {
        items.append(item)
    }
    
    func removeItem(at index: Int) {
        items.remove(at: index)
    }
    
    func clearCart() {
        items.removeAll()
    }
    
}

struct Example4: View {
    @StateObject private var cartManager = CartManagerViewModel()
    @State private var itemName: String = ""
    @State private var itemPrice: String = ""
    @State private var isShowCart: Bool = false
    @State private var isShowProfile: Bool = false
    
    var body: some View {
        NavigationStack{
            VStack {
                CustomTextField(text: $itemName, placeholder: "Item Name")
                CustomTextField(text: $itemPrice, placeholder: "Item Price")
                
                Button {
                    cartManager.addItem(Item(name: itemName, price: Double(itemPrice) ?? 0.0))
                    itemName = ""
                    itemPrice = ""
                } label: {
                    Text("Add Item to Cart")
                        .font(.headline)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(8)
                }

                Spacer()
            }
            .toolbar(content: {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        isShowCart.toggle()
                    } label: {
                        Image(systemName: "cart.fill")
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        isShowProfile.toggle()
                    } label: {
                        Image(systemName: "person.crop.circle")
                    }
                }
            })
            .navigationTitle("Product count: \(cartManager.items.count)")
            .navigationDestination(isPresented: $isShowCart) {
                CartView()
            }
            .navigationDestination(isPresented: $isShowProfile) {
                ProfileView()
            }
        }
        .environmentObject(cartManager)
    }
}

// textfield for adding item name and price

struct CustomTextField: View {
    @Binding var text: String
    var placeholder: String
    var body: some View {
        TextField(placeholder, text: $text)
            .textFieldStyle(RoundedBorderTextFieldStyle())
            .padding(.horizontal, 16)
            .padding(.vertical, 8)
    }
}

// get cartManager from the environmentObject and show list of items in cart along with total price

struct CartView: View {
    @EnvironmentObject var cartManager: CartManagerViewModel
    @State private var isShowProfile: Bool = false
    var body: some View {
        VStack {
            List {
                ForEach(cartManager.items) { item in
                    HStack {
                        Text(item.name)
                        Spacer()
                        Text("$\(item.price, specifier: "%.2f")")
                    }
                }
                .onDelete { indexSet in
                    indexSet.forEach { index in
                        cartManager.removeItem(at: index)
                    }
                }
            }
            
            Spacer()
           
            Text("Total Price: $\(cartManager.totalPrice, specifier: "%.2f")")
                .font(.headline)
                .padding()
        }
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    cartManager.clearCart()
                } label: {
                    Text("Clear Cart")
                }
            }

            ToolbarItem(placement: .navigationBarTrailing) {
                Button {
                    isShowProfile.toggle()
                } label: {
                    Text("Show")
                }
            }
        }
        .sheet(isPresented: $isShowProfile) {
                ProfileView()
        }
    }
}

// profile in that display cart item count and total price

struct ProfileView: View {
    @EnvironmentObject var cartManager: CartManagerViewModel
    var body: some View {
        VStack(spacing: 20) {
            Text("Profile")
                .font(.largeTitle)
                .bold()
            
            Text("Items in Cart: \(cartManager.items.count)")
                .font(.title2)
            
            Text("Total Price: $\(cartManager.totalPrice, specifier: "%.2f")")
                .font(.title2)
            
            Spacer()
        }
        .padding()
    }
}




#Preview {
    Example4()
        .environmentObject(CartManagerViewModel())
}
