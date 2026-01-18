//
//  LandmarkList.swift
//  learnSwiftUI
//
//  Created by Vasu Nageshri on 11/01/26.
//

import SwiftUI

struct LandmarkList: View {
    var body: some View {
        NavigationSplitView{
            List(landmarks) { landmark in
                NavigationLink{
                    LandMarkDetails(landmark: landmark)
                } label: {
                    LandmarkRowView(landmark: landmark)
                }
            }
            .navigationTitle("Landmarks")
        } detail: {
            Text("Selected Landmark")
        }
        
    }
}

#Preview {
    LandmarkList()
}
