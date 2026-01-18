//
//  Landmark.swift
//  learnSwiftUI
//
//  Created by Vasu Nageshri on 11/01/26.
//

import Foundation
import SwiftUI

struct Landmark: Hashable, Codable, Identifiable {
    var id: Int
    var name: String
    var park: String
    var state: String
    var description: String
    
    private var imageName: String
    var image: Image {
        Image(imageName)
    }
    
    private var coordinates: Coordinates
    var locationCoordinate: Coordinates {
        coordinates
    }
}

struct Coordinates: Hashable, Codable {
    var latitude: Double
    var longitude: Double
}
