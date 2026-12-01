//
//  QuantityModifier.swift
//  FirstTask
//
//  Created by Fatma on 25/11/2026.
//

import SwiftUI

struct QuantityModifier: View {
    @Binding var quantity: Int
    
    var body : some View {
        VStack {
            Text("Quantity").textCase(.uppercase)
                .font(.headline).frame(maxWidth: .infinity, alignment: .leading)
            
            HStack {
                HStack{
                    Button {
                        if quantity > 1 {
                            quantity -= 1
                        }
                    } label: {
                        Image(systemName: "minus")
                    }
                    .disabled(quantity <= 1)
                    .foregroundStyle(quantity <= 1 ? .gray : .black)
                    .padding(8)
                    
                    
                    Text("\(quantity)")
                        .frame(minWidth: 20)
                        .padding(8)
                    
                    Button {
                        quantity += 1
                    } label: {
                        Image(systemName: "plus")
                    }
                    .foregroundStyle(.black)
                    .padding(8)
                    
                }
                .background(Color(.systemGray5))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
    }
}
