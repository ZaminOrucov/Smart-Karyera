//
//  UsefulLinksView.swift
//  SmartKaryera
//
//  Created by Zamin Orucov on 8/22/25.
//

import SwiftUI

struct UsefulLinksView: View {
    let links = [
            ("Azərbaycan Respublikası Əmək və Əhalinin Sosial Müdafiəsi Nazirliyi", "https://www.msa.gov.az/"),
            ("Dövlət Məşğulluq Agentliyi", "https://www.employment.gov.az/"),
            ("Peşə Təhsili Portalı", "https://www.ptp.gov.az/"),
            ("Karyera Təlimləri Platforması", "https://www.karyera.az/")
        ]
    var body: some View {
       
        ScrollView {
                    VStack(spacing: 20) {
                      
                        
                        ForEach(links, id: \.0) { link in
                            LinkCard(title: link.0, urlString: link.1)
                        }
                        
                        Spacer()
                    }
                    .padding()
                }
                .navigationTitle("Faydalı Linklər")
                .navigationBarTitleDisplayMode(.inline)
    }
}
struct LinkCard: View {
    var title: String
    var urlString: String
    
    var body: some View {
        Button(action: {
            if let url = URL(string: urlString) {
                UIApplication.shared.open(url)
            }
        }) {
            HStack {
                Image(systemName: "link.circle.fill")
                    .font(.title2)
                    .foregroundColor(.blue)
                    .padding(12)
                    .background(Color.blue.opacity(0.2))
                    .clipShape(Circle())
                
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .lineLimit(2)
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(14)
            .shadow(color: .black.opacity(0.05), radius: 4, x: 0, y: 3)
        }
        .buttonStyle(PlainButtonStyle())
    }
}


#Preview {
    UsefulLinksView()
}
