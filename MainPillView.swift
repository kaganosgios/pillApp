//
//  MainPillView.swift
//  pillDeneme
//
//  Created by KağanKAPLAN on 16.08.2025.
//

import SwiftUI

struct MainPillView: View {
    @State private var secim : String = "All Accessories"
    let kategori = ["All Accessories", "Magsafe", "Watch Straps","Macbook Accesories","iphone Cases","Keyboards","Headphones"]
    var body: some View {
        VStack{
            ScrollView(.horizontal, showsIndicators: false){
                        HStack(spacing: 10){
                            if let first = kategori.first(where: { $0 == secim }) {
                                PillAction(title: first, secim: true) {
                                    secim = first
                                }
                                .id(first)
                            }
                            
                            ForEach(kategori.filter { $0 != secim }, id: \.self) { kategori in
                                PillAction(title: kategori, secim: false) {
                                    withAnimation {
                                        secim = kategori
                                    }
                                }
                                .id(kategori)
                            }
                        }
                        .padding()
                    }
            Spacer()
            KategoriThings(kategori: secim)
            Spacer()
        }
    }
}

#Preview {
    MainPillView()
}
