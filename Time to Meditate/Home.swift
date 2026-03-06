//
//  Home.swift
//  Time to Meditate
//
//  Created by Saurav Kumar on 09/02/26.
//

import SwiftUI

struct Home: View {
    
    private let url = URL(string: "https://www.brahmakumaris.com/meditation")!
    
    @State private var isLoading = true
    @State private var didFail = false
    @State private var reloadID = UUID()
    
    var body: some View {
        ZStack {
            
            WebView(url,
                    isLoading: $isLoading,
                    didFail: $didFail)
            .id(reloadID)
            .opacity(didFail ? 0 : 1)
            
            if isLoading {
                ProgressView("Loading...")
                    .scaleEffect(1.2)
            }
            
            if didFail {
                VStack(spacing: 16) {
                    Text("Failed to load page")
                        .font(.headline)
                    
                    Button("Retry") {
                        isLoading = true
                        didFail = false
                        reloadID = UUID()
                    }
                }
            }
        }
    }
}


#Preview {
    Home()
}
