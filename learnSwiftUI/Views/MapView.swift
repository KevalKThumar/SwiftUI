//
//  MapView.swift
//  learnSwiftUI
//
//  Created by Vasu Nageshri on 10/01/26.
//

import SwiftUI
import MapKit

struct MapView: View {
    var latitude: Double
    var longitude: Double

    var body: some View {
        
        Map(position: .constant(.region(
            MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: latitude, longitude: longitude),
                span: MKCoordinateSpan(latitudeDelta: 0.1, longitudeDelta: 0.1)
            )
        )))
        .mapStyle(.hybrid)
    }
}

#Preview {
    MapView(latitude: 23.0216, longitude: 72.5797)
}
