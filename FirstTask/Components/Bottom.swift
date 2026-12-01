//
//  Bottom.swift
//  FirstTask
//
//  Created by Fatma on 25/11/2026.
//
 
import SwiftUI

struct Bottom: View {
    var body: some View{
        HStack{
            
            
            Button("Add to Cart") {
                // Add to cart
            }
            .fontWeight(.semibold)
            .frame(maxWidth: .infinity)
            .padding()
            .foregroundStyle(.white)
            .background(.black)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .background(.background)
            .frame(height: 50)
            
            Button {
                    // Share product
                } label: {
                    Image(systemName: "point.3.filled.connected.trianglepath.dotted")
                        .font(.system(size: 18, weight: .semibold))
                        .frame(width: 50, height: 50)
                        .background(Color(.systemGray5))
                        .foregroundStyle(Color(.black))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
        }.background(.white).padding(.horizontal)

    }
    
}
