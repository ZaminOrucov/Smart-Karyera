//
//  SwiftUIMain.swift
//  SmartKaryera
//
//  Created by Zamin Orucov on 8/21/25.
//

import SwiftUI

struct SwiftUIMain: View {
    var body: some View {
        NavigationStack{
            VStack{
                TabView{
                    KAryeraChat()
                        .tabItem{
                            Image(systemName: "bubble.left.and.bubble.right")
                            Text("Karyera Chat")
                        }
                    Səhifələr()
                        .tabItem{
                            Image(systemName: "list.bullet")
                            Text("Səhifələr")
                        }
                    Vakansiyalar()
                        .tabItem {
                            Image(systemName: "accessibility.fill")
                            Text("Vakansiyalar")
                        }
                   Profil()
                        .tabItem{
                            Image(systemName: "person.circle")
                            Text("Profil")
                        }
                }
            }
        }
    }
    struct KAryeraChat: View {
        var body: some View {
            Image(systemName: "bubble.left.and.bubble.right")
        }
    }
    struct Səhifələr: View {
        var body: some View {
            Image(systemName: "list.bullet")
        }
    }
    struct Vakansiyalar: View {
        var body: some View {
            Image(systemName: "accessibility.fill")
        }
    }
    struct Profil: View {
        var body: some View {
            Image(systemName: "person.circle")
        }
    }
}

#Preview {
    SwiftUIMain()
}
