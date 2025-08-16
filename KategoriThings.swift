//
//  KategoriThings.swift
//  pillDeneme
//
//  Created by KağanKAPLAN on 16.08.2025.
//

import SwiftUI

struct KategoriThings: View {
    var kategori : String
    var body: some View {
        if kategori == "All Accessories" {
            List(1..<10){ i in
                Text("aksesuar item \(i)")
                    .font(.headline)
                    .padding()
                
            }
        }
        else if kategori == "Magsafe" {
            List(1..<5){i in
                Text("magsafe item \(i)")
                    .font(.headline)
                    .padding()}
        }
        else if kategori == "Watch Straps"{
            List(1..<4){i in
            Text("watch band item \(i)")
                    .font(.headline)
                    .padding()
                
            }
        }
        else if kategori == "Macbook Accesories"{
            List(1..<5){i in
            Text("Macbook Accesories item \(i)")
                    .font(.headline)
                    .padding()
                
            }
        }
        else if kategori == "iphone Cases"{
            List(1..<7){i in
            Text("iPhone Casesitem \(i)")
                    .font(.headline)
                    .padding()
                
            }
        }
        else if kategori == "Keyboards"{
            List(1..<5){i in
            Text("Keyboards item \(i)")
                    .font(.headline)
                    .padding()
                
            }
        }
        else if kategori == "Headphones"{
            List(1..<5){i in
            Text("Headphones \(i)")
                    .font(.headline)
                    .padding()
                
            }
        }
        
    }
}

#Preview {
    KategoriThings(kategori: "All Accessories")
}
