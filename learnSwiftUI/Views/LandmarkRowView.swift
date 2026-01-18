//
//  LandmarkRowView.swift
//  learnSwiftUI
//
//  Created by Vasu Nageshri on 11/01/26.
//

import SwiftUI

struct LandmarkRowView: View {
    
    var landmark: Landmark
    
    var body: some View {
        HStack{
            landmark.image
                .resizable()
                .frame(width: 50, height: 50)
            
            Text(landmark.name)
                .font(.headline)
                .foregroundColor(.secondary)
            
            Spacer()
        }
    }
}

#Preview("Keval Thumar") {
    Group {
        LandmarkRowView(landmark: landmarks[0])
        LandmarkRowView(landmark: landmarks[1])
        LandmarkRowView(landmark: landmarks[2])
        LandmarkRowView(landmark: landmarks[3])
    }
}

#Preview("Turtle Rock") {
    LandmarkRowView(landmark: landmarks[1])
}
