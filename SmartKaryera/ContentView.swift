//
//  ContentView.swift
//  SmartKaryera
//
//  Created by Zamin Orucov on 8/20/25.
//

import SwiftUI
import SwiftData

struct ContentView: View {
    @State private var userName=""
    @State private var password=""
    var body: some View {
        NavigationStack{
            
            VStack{
                
                //  Color .blue.opacity(0.6)
                Image("ƏƏSM")
                
                Text("Əmək və Əhalinin Sosial Müdafiəsi Nazirliyi")
                    .foregroundStyle(.fill)
                    .font(.headline)
                TextField("Adınızı daxil edin", text: $userName)
                    .padding()
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .cornerRadius(10)
                SecureField("Şifrənizi daxil edin", text: $password)
                    .padding()
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                NavigationLink(destination: SwiftUIMain()){
                    Text("Daxil ol")
                        .padding()
                        .frame(width: 200, height: 40)
                        .background(Color.blue)
                        .foregroundStyle(.white)
                        .cornerRadius(10)
                }
                //                Button("Daxil ol"){}
                //                    .padding()
                //                    .frame(width: 200, height: 40)
                //                    .background(Color.blue)
                //                    .foregroundStyle(.white)
                //                    .cornerRadius(10)
                
                HStack{
                    Text("Şifrəni ubutdun:")
                    Button("Şifrəni yenilə"){
                        
                    }
                    .foregroundStyle(Color.blue)
                    .padding()
                }
                
                VStack{
                    
                    Button("Qeydiyyatdan keç"){
                        
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                    .foregroundStyle(Color.blue)
                    .padding()
                }
            }
        }
    }
}
#Preview {
    ContentView()
        .modelContainer(for: Item.self, inMemory: true)
}
