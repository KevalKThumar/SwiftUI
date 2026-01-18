//
//  ImageView.swift
//  learnSwiftUI
//
//  Created by Vasu Nageshri on 10/01/26.
//

import SwiftUI

struct ImageView: View {
    var image: Image
    
    var body: some View {
        image
            .resizable()
            .frame(width: 150, height: 150)
            .aspectRatio(contentMode: .fit)
            .clipShape(Circle())
            .overlay {
                Circle().stroke(.white, lineWidth: 4)
            }
            .shadow(radius: 7)
            .padding()
    }
}

#Preview {
    ImageView(image: Image("keval"))
}
