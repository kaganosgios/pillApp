//
//  PillAction.swift
//  pillDeneme
//
//  Created by KağanKAPLAN on 16.08.2025.
//

import SwiftUI

struct PillAction: View {
    var title : String
    var secim : Bool
    var action: () -> Void
    var body: some View {
        Button(action: action){
            Text(title)
                .font(.caption2)
                .padding(.vertical, 8)
                .padding(.horizontal, 16)
                .background(secim ? Color.black: Color.gray.opacity(0.2))
                .foregroundColor(secim ? .white : .black )
                .clipShape(.capsule)
                .animation(.easeOut, value: secim)
            
                
        }
    }
}

