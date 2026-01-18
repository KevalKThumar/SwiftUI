//
//  LandMarkDetails.swift
//  learnSwiftUI
//
//  Created by Vasu Nageshri on 11/01/26.
//

import SwiftUI

struct LandMarkDetails: View {
    var landmark:Landmark
    var body: some View {
        VStack {
            MapView(latitude: landmark.locationCoordinate.latitude, longitude: landmark.locationCoordinate.longitude)
                .frame(height: 200)
            
            ImageView(image: landmark.image)
                .padding(.top, -100)
            ScrollView{
                VStack(alignment: .leading) {
                    Text(landmark.name)
                        .font(.title)
                        .fontWeight(.bold)
                    HStack {
                        Text(landmark.park)
                            .font(.title3)
                            .fontWeight(.semibold)
                        Spacer()
                        Text(landmark.state)
                            .font(.title3)
                            .fontWeight(.semibold)
                    }
                    Divider()
                    Text("About \(landmark.name)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .padding(.bottom, 2)
                    Text(landmark.description)
                        .font(.body)
                }
                .padding()
            }
        }
    }
}

#Preview {
    LandMarkDetails(landmark: landmarks[0])
}
