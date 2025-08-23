//
//  SwiftUIMain.swift
//  SmartKaryera
//
//  Created by Zamin Orucov on 8/21/25.
//

import SwiftUI

struct SwiftUIMain: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    var body: some View {
      
        NavigationStack{
            VStack{
                TabView{
                    Səhifələr()
                        .tabItem{
                            Image(systemName: "list.bullet")
                            Text("Səhifələr")
                        }
                    KAryeraChat()
                        .tabItem{
                            Image(systemName: "bubble.left.and.bubble.right")
                            Text("Karyera Chat")
                        }
                    
                    Vakansiyalar()
                        .tabItem {
                            Image(systemName: "sparkles.tv.fill")
                            Text("Karyera Portalı")
                        }
                    ProfileMenuView()
                        .tabItem{
                            Image(systemName: "line.3.horizontal.circle.fill")
                            Text("Daha çox")
                        }
                    
                }
            }
        }
    }
    
    struct KAryeraChat: View {
        @State private var message = ""
        @State private var chatHistory: [ChatMessage] = [
            ChatMessage(text: "Salam! Mən sənin karyera üzrə süni intellekt köməkçinəm 🤖", isUser: false)
        ]
        var body: some View {
            
            NavigationView {
                VStack {
                    ScrollView {
                        ForEach(chatHistory) { msg in
                            HStack {
                                if msg.isUser {
                                    Spacer()
                                    Text(msg.text)
                                        .padding()
                                        .background(Color.blue.opacity(0.8))
                                        .foregroundColor(.white)
                                        .cornerRadius(12)
                                        .frame(maxWidth: 250, alignment: .trailing)
                                } else {
                                    Text(msg.text)
                                        .padding()
                                        .background(Color.gray.opacity(0.2))
                                        .cornerRadius(12)
                                        .frame(maxWidth: 250, alignment: .leading)
                                    Spacer()
                                }
                            }
                            .padding(.horizontal)
                            .padding(.vertical, 4)
                        }
                    }
                    
                    Divider()
                    
                    HStack {
                        TextField("Mesaj yaz...", text: $message)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                        
                        Button(action: sendMessage) {
                            Image(systemName: "paperplane.fill")
                                .font(.title2)
                                .foregroundColor(.blue)
                        }
                    }
                    .padding()
                }
                .navigationTitle("Karyera Chat")
            }
        }
        
        func sendMessage() {
            guard !message.isEmpty else { return }
            chatHistory.append(ChatMessage(text: message, isUser: true))
            message = ""
            
            // Burada hələlik AI cavabı imitasiya olunur
            DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
                chatHistory.append(ChatMessage(text: "Maraqlı sualdır, davam elə! ✨", isUser: false))
            }
        }
    }
    
    struct ChatMessage: Identifiable {
        let id = UUID()
        let text: String
        let isUser: Bool
        
    }
}
struct CareerOptionCard: View {
   
    var icon: String
    var title: String
    
    var body: some View {
        HStack(spacing: 15) {
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: 40, height: 40)
                .foregroundColor(.blue)
                .padding(10)
                .background(Color.blue.opacity(0.1))
                .clipShape(Circle())
            
            Text(title)
                .font(.headline)
                .foregroundColor(.primary)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
    }
}

struct Səhifələr: View {
    @State private var currentIndex = 0
    let sliderImages = ["scribble", "pencil.tip.crop.circle.fill", "trash.square", "slide4", "trash.square", "slide6", "rectangle.and.pencil.and.ellipsis", "slide8"]
    
    var body: some View {
       
        ScrollView {
            VStack(spacing: 20) {
                // MARK: - Slider
                TabView(selection: $currentIndex) {
                    ForEach(0..<sliderImages.count, id: \.self) { index in
                        Image(systemName:(sliderImages[index]))
                            .resizable()
                            .scaledToFill()
                            .frame(height: 250)
                            .clipped()
                            .cornerRadius(16)
                            .background(Color.blue)
                            .foregroundStyle(Color.white)
                            .tag(index)
                    }
                }
                .tabViewStyle(PageTabViewStyle(indexDisplayMode: .automatic))
                .frame(height: 250)
                .padding(.horizontal)
                
                // MARK: - Programs Menu
                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 20) {
                    
                    ProgramCard(title: "Özünüməşğulluq", imageName: "briefcase.fill", color: .blue)
                        .padding()
                    ProgramCard(title: "Peşə Kursları", imageName: "graduationcap.fill", color: .green)
                        .padding()
                    ProgramCard(title: "DMA Proqramı 1", imageName: "building.2.fill", color: .purple)
                        .padding()
                    ProgramCard(title: "DMA Proqramı 2", imageName: "person.3.fill", color: .orange)
                        .padding()
                }
                .padding()
            }
        }
        .navigationTitle("Proqramlar")
    }
}

// MARK: - Program Card Component
struct ProgramCard: View {
    let title: String
    let imageName: String
    let color: Color
    
    var body: some View {
        
        VStack(spacing: 12) {
            Image(systemName: imageName)
                .font(.system(size: 40))
                .foregroundColor(.white)
                .padding()
                .background(color)
                .clipShape(Circle())
            
            Text(title)
                .font(.headline)
                .foregroundColor(.primary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, minHeight: 140)
        .background(Color(.systemGray6))
        .cornerRadius(16)
        .shadow(color: Color.black.opacity(0.1), radius: 6, x: 0, y: 4)
    }
}

struct Vakansiyalar: View {
    let sliderImages = ["building.columns.fill", "briefcase.fill", "person.text.rectangle.fill", "link.circle.fill", "newspaper.fill"]
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                // 🔹 SLIDER
                TabView {
                    ForEach(sliderImages, id: \.self) { image in
                        ZStack {
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.blue.opacity(0.1))
                                .shadow(radius: 4)
                            
                            Image(systemName: image)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 150)
                                .foregroundColor(.blue)
                        }
                        .padding(.horizontal, 20)
                    }
                }
                .frame(height: 200)
                .tabViewStyle(PageTabViewStyle())
                .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
                
                // 🔹 KARYERA SEÇİMLƏRİ
                
                .padding(.horizontal)
                NavigationView {
                    ScrollView {
                        VStack(spacing: 20) {
                            
                            NavigationLink(destination: CareerTrainingsView()) {
                                CareerCardGradient(icon: "graduationcap.fill",
                                                   title: "Karyera Təlimlər",
                                                   description: "Peşəkar təlimlər və kurslar haqqında məlumat",
                                                   gradient: LinearGradient(colors: [Color.blue, Color.blue.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            }
                            
                            NavigationLink(destination: CreateCVView()) {
                                CareerCardGradient(icon: "doc.text.fill",
                                                   title: "CV Yarat",
                                                   description: "Peşəkar CV hazırlama vasitəsi",
                                                   gradient: LinearGradient(colors: [Color.green, Color.green.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            }
                            
                            NavigationLink(destination: UsefulLinksView()) {
                                CareerCardGradient(icon: "link.circle.fill",
                                                   title: "Faydalı Linklər",
                                                   description: "Əlaqədar portallar və resurslar",
                                                   gradient: LinearGradient(colors: [Color.orange, Color.orange.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            }
                            
                            NavigationLink(destination: NewsView()) {
                                CareerCardGradient(icon: "newspaper.fill",
                                                   title: "Son Xəbərlər",
                                                   description: "Karyera ilə bağlı yeniliklər",
                                                   gradient: LinearGradient(colors: [Color.red, Color.red.opacity(0.6)], startPoint: .topLeading, endPoint: .bottomTrailing))
                            }
                            
                        }
                        .padding()
                    }}
                
            }
            .navigationTitle("Karyera Portalı")
            .navigationBarTitleDisplayMode(.inline)
        }
    }}
struct CareerCardGradient: View {
    var icon: String
    var title: String
    var description: String
    var gradient: LinearGradient
    
    var body: some View {
        HStack(spacing: 15) {
            ZStack {
                Circle()
                    .fill(Color.white.opacity(0.3))
                    .frame(width: 60, height: 60)
                Image(systemName: icon)
                    .font(.title)
                    .foregroundColor(.white)
            }
            
            VStack(alignment: .leading, spacing: 6) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.white)
                Text(description)
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.8))
                    .lineLimit(2)
            }
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .foregroundColor(.white.opacity(0.8))
        }
        .padding()
        .background(gradient)
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 4)
    }
}
struct ProfileMenuView: View {
    var body: some View {
        NavigationView {
            List {
                // 1. Profil → əvvəlki profile screen-ə keçid
                NavigationLink(destination: Profil()) {
                    HStack {
                        Image(systemName: "person.fill")
                            .foregroundColor(.blue)
                        Text("Profil")
                            .font(.headline)
                    }
                    .padding(.vertical, 8)
                }
                
                // 2. Bütün filiallar
                NavigationLink(destination: BranchesView()) {
                    HStack {
                        Image(systemName: "building.2.fill")
                            .foregroundColor(.green)
                        Text("Bütün filiallar")
                            .font(.headline)
                    }
                    .padding(.vertical, 8)
                }
                
                // 3. Müraciət et
                NavigationLink(destination: ApplicationView()) {
                    HStack {
                        Image(systemName: "square.and.pencil")
                            .foregroundColor(.orange)
                        Text("Müraciət et")
                            .font(.headline)
                    }
                    .padding(.vertical, 8)
                }
                
                // 4. Nazirlik haqqında
                NavigationLink(destination: AboutMinistryView()) {
                    HStack {
                        Image(systemName: "info.circle.fill")
                            .foregroundColor(.purple)
                        Text("Agentlik haqqında")
                            .font(.headline)
                    }
                    .padding(.vertical, 8)
                }
            }
            .navigationTitle("Profil Menyu")
            .listStyle(InsetGroupedListStyle())
        }
        
    }
    
}
//struct ApplicationView: View {
//    @State private var selectedOption = "Təklif"
//    let options = ["Ərizə", "Şikayət", "Təklif"]
//
//    @State private var firstName = ""
//    @State private var lastName = ""
//    @State private var phone = ""
//    @State private var email = ""
//    @State private var subject = ""
//    @State private var message = ""
//
//    var body: some View {
//        ScrollView {
//            VStack(alignment: .leading, spacing: 20) {
//
//                // ==================== Radio Buttons ====================
//                Text("Seçim edin:")
//                    .font(.headline)
//
//                Picker("Seçim", selection: $selectedOption) {
//                    ForEach(options, id: \.self) { option in
//                        Text(option)
//                    }
//                }
//                .pickerStyle(SegmentedPickerStyle())
//
//                Divider()
//
//                // ==================== Form Fields ====================
//
//                Group {
//
//                    TextField("Ad", text: $firstName)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//
//                    TextField("Soyad", text: $lastName)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//
//                    TextField("Əlaqə nömrəsi", text: $phone)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//                        .keyboardType(.phonePad)
//
//                    TextField("E-mail adresi", text: $email)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//                        .keyboardType(.emailAddress)
//
//                    TextField("Mövzu", text: $subject)
//                        .textFieldStyle(RoundedBorderTextFieldStyle())
//
//                    TextEditor(text: $message)
//                        .frame(height: 150)
//                        .overlay(
//                            RoundedRectangle(cornerRadius: 8)
//                                .stroke(Color.gray.opacity(0.5), lineWidth: 1)
//                        )
//                        .padding(.bottom, 10)
//                }
//
//                // ==================== Göndər Button ====================
//                Button(action: sendApplication) {
//                    Text("Göndər")
//                        .font(.headline)
//                        .foregroundColor(.white)
//                        .frame(maxWidth: .infinity)
//                        .padding()
//                        .background(Color.blue)
//                        .cornerRadius(12)
//                }
//
//                Spacer()
//            }
//            .padding()
//        }
//        .navigationTitle("Müraciət et")
//    }
//
//    // ==================== Göndər funksiyası ====================
//    func sendApplication() {
//        // Burada backend və ya email göndərmə funksiyasını əlavə edə bilərsən
//        print("Seçilmiş: \(selectedOption)")
//        print("Ad: \(firstName), Soyad: \(lastName)")
//        print("Əlaqə: \(phone), Email: \(email)")
//        print("Subject: \(subject)")
//        print("Message: \(message)")
//    }
//}

struct ApplicationView: View {
    @State private var selectedOption = "Təklif et"
    let options = ["Ərizə", "Şikayət", "Təklif"]
    
    @State private var fullName = ""
    @State private var phone = ""
    @State private var email = ""
    @State private var subject = ""
    @State private var message = ""
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // ==================== Radio Buttons ====================
                Picker("Seçim", selection: $selectedOption) {
                    ForEach(options, id: \.self) { option in
                        Text(option)
                    }
                }
                .pickerStyle(SegmentedPickerStyle())
                
                // ==================== Form Fields ====================
                VStack(spacing: 15) {
                    // Ad + Soyad birləşdirilmiş sahə
                    HStack {
                        Image(systemName: "person.fill")
                            .foregroundColor(.blue)
                        TextField("Ad və Soyad", text: $fullName)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    
                    // Digər sahələr
                    HStack{
                        Image(systemName: "phone.fill")
                            .foregroundColor(.blue)
                        TextField("Əlaqə nömrəsi", text: $phone)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                            .keyboardType(.phonePad)
                    }
                    HStack{
                        Image(systemName: "envelope.fill")
                            .foregroundColor(.blue)
                        TextField("E-mail adresi", text: $email)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                        .keyboardType(.emailAddress)}
                    HStack{
                        Image(systemName: "pencil")
                            .foregroundColor(.blue)
                        TextField("Subject", text: $subject)
                            .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                    // Mətni yazmaq üçün TextEditor
                    Text("Mətn daxil et")
                        .foregroundStyle(Color.blue)
                    TextEditor(text: $message)
                        .frame(height: 150)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray.opacity(0.5), lineWidth: 1)
                        )
                }
                
                // ==================== Göndər Button ====================
                Button(action: sendApplication) {
                    Text("Göndər")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(12)
                }
                
                Spacer()
            }
            .padding()
        }
        .navigationTitle("Müraciət et")
    }
    
    func sendApplication() {
        print("Seçilmiş: \(selectedOption)")
        print("Ad və Soyad: \(fullName)")
        print("Əlaqə: \(phone), Email: \(email)")
        print("Subject: \(subject)")
        print("Message: \(message)")
    }
}
struct AboutMinistryView: View {
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                
                // Nazirlik şəkli və başlıq
                Image("DMAlogo")
                    .resizable()
                    .scaledToFit()
                    .frame(height: 150)
                    .foregroundColor(.blue)
                    .padding(.top, 20)
                    .frame(maxWidth: .infinity)
                
                Divider()
                
                // Nazirlik haqqında mətn (özün yazacaqsan)
                VStack(alignment: .leading, spacing: 12) {
                    Text("Agentlik haqqında")
                        .font(.headline)
                        .foregroundColor(.blue)
                    
                    Text("""
                           📌 NMR Əmək və Əhalinin Sosial Müdafiəsi Nazirliyinin tabeliyində fəaliyyət göstərən Agentlik işaxtaran və işsiz şəxslərin məşğulluğunu təmin edir, əmək bazarını təhlil edir, özünüməşğulluq və peşə hazırlığı proqramlarını həyata keçirir. Məqsəd vətəndaşların layiqli işlə təmin olunmasına dəstək vermək və məşğulluq imkanlarını genişləndirməkdir.
                           """)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineSpacing(6)
                    
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
                Spacer(minLength: 40)
                HStack(spacing: 30) {
                    SocialCircleIcon(icon: "logo.instagram", color: .purple)
                    SocialCircleIcon(icon: "logo.facebook", color: .blue)
                    SocialCircleIcon(icon: "logo.whatsapp", color: .green)
                    SocialCircleIcon(icon: "logo.linkedin", color: .cyan)
                }
                .padding()
            }
            .padding()
        }
        .navigationTitle("Agentlik haqqında")
        .navigationBarTitleDisplayMode(.inline)
    }
}
struct SocialCircleIcon: View {
    var icon: String
    var color: Color
    
    var body: some View {
        Button(action: {}) {
            Image(systemName: "link") // Burada öz logonu əlavə edə bilərsən
                .font(.system(size: 22, weight: .bold))
                .foregroundColor(.white)
                .padding(18)
                .background(color)
                .clipShape(Circle())
                .shadow(radius: 4)
        }
    }
}
struct BranchesView: View {
    @State private var expandedBranch: String? = nil
    
    //    let branches: [Branch] = [
    //        Branch(name: "Naxçıvan şəhər filialı", manager: "Eyvazov Elmar Həsənalı oğlu", address: "Naxçıvan şəhər, Heydər Əliyev prospekti 42A", phone: "0602554255"),
    //        Branch(name: "Şahbuz rayon filialı", manager: "", address: "", phone: ""),
    //        Branch(name: "Ordubad rayon filialı", manager: "", address: "", phone: ""),
    //        Branch(name: "Culfa rayon filialı", manager: "", address: "", phone: ""),
    //        Branch(name: "Sədərək rayon filialı", manager: "", address: "", phone: ""),
    //        Branch(name: "Kəngərli rayon filialı", manager: "", address: "", phone: ""),
    //        Branch(name: "Babək rayon filialı", manager: "", address: "", phone: "")
    //    ]
    let branches: [Branch] = [
        Branch(name: "Naxçıvan şəhər Sektoru", manager: "Eyvazov Elmar Həsənalı oğlu", address: "Naxçıvan şəhər, Heydər Əliyev prospekti 42A", phone: "0602554255",worktime: "9:00-18:00"),
        Branch(name: "Şərur rayon Sektoru", manager: "", address: "", phone: "",worktime: "9:00-18:00"),
        Branch(name: "Babək rayon Sektoru", manager: "", address: "", phone: "",worktime: "9:00-18:00"),
        Branch(name: "Ordubad rayon Sektoru", manager: "", address: "", phone: "",worktime: "9:00-18:00"),
        Branch(name: "Culfa rayon Sektoru", manager: "", address: "", phone: "",worktime: "9:00-18:00"),
        Branch(name: "Şahbuz rayon Sektoru", manager: "", address: "", phone: "",worktime: "9:00-18:00"),
        Branch(name: "Kəngərli rayon Sektoru", manager: "", address: "", phone: "",worktime: "9:00-18:00"),
        Branch(name: "Sədərək rayon Sektoru", manager: "", address: "", phone: "",worktime: "9:00-18:00")
    ]
    var body: some View {
        NavigationView {
            ScrollView {
                LazyVStack(spacing: 15) {
                    ForEach(branches, id: \.name) { branch in
                        BranchCard(branch: branch, isExpanded: expandedBranch == branch.name)
                            .onTapGesture {
                                withAnimation(.spring()) {
                                    expandedBranch = (expandedBranch == branch.name) ? nil : branch.name
                                }
                            }
                    }
                }
                .padding()
            }
            .navigationTitle("Bütün Filiallar")
            .background(Color(.systemGray6).edgesIgnoringSafeArea(.all))
        }
    }
}

// ==================== Branch Card ====================
struct BranchCard: View {
    let branch: Branch
    let isExpanded: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: "building.2.fill")
                    .foregroundColor(.blue)
                    .font(.title2)
                Text(branch.name)
                    .font(.headline)
                    .foregroundColor(.black)
                Spacer()
                Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                    .foregroundColor(.gray)
            }
            
            if isExpanded {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Sektor müdiri: \(branch.manager)")
                    Text("Ünvan: \(branch.address)")
                    Text("Əlaqə nömrəsi: \(branch.phone)")
                    Text("İş vaxtı: \(branch.worktime)")
                }
                .font(.subheadline)
                .foregroundColor(.gray)
                .transition(.opacity.combined(with: .slide))
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: Color.black.opacity(0.05), radius: 5, x: 0, y: 3)
    }
}

// ==================== Branch Model ====================
struct Branch {
    let name: String
    let manager: String
    let address: String
    let phone: String
    let worktime: String
}

//struct BranchesView: View {
//    @State private var expandedBranch: String? = nil
//
//    let branches: [Branch] = [
//        Branch(name: "Naxçıvan şəhər Sektoru", manager: "Eyvazov Elmar Həsənalı oğlu", address: "Naxçıvan şəhər, Heydər Əliyev prospekti 42A", phone: "0602554255"),
//        Branch(name: "Şərur rayon Sektoru", manager: "", address: "", phone: ""),
//        Branch(name: "Babək rayon Sektoru", manager: "", address: "", phone: ""),
//        Branch(name: "Ordubad rayon Sektoru", manager: "", address: "", phone: ""),
//        Branch(name: "Culfa rayon Sektoru", manager: "", address: "", phone: ""),
//        Branch(name: "Şahbuz rayon Sektoru", manager: "", address: "", phone: ""),
//        Branch(name: "Kəngərli rayon Sektoru", manager: "", address: "", phone: ""),
//        Branch(name: "Sədərək rayon Sektoru", manager: "", address: "", phone: "")
//    ]
//
//    var body: some View {
//        NavigationView {
//            List {
//                ForEach(branches, id: \.name) { branch in
//                    DisclosureGroup(
//                        isExpanded: Binding(
//                            get: { expandedBranch == branch.name },
//                            set: { expandedBranch = $0 ? branch.name : nil }
//                        ),
//                        content: {
//                            VStack(alignment: .leading, spacing: 8) {
//                                Text("Sektor müdiri: \(branch.manager)")
//                                Text("Ünvan: \(branch.address)")
//                                Text("Əlaqə nömrəsi: \(branch.phone)")
//                            }
//                            .padding(.vertical, 5)
//                            .font(.subheadline)
//                            .foregroundColor(.gray)
//                        },
//                        label: {
//                            Text(branch.name)
//                                .font(.headline)
//                        }
//                    )
//                }
//            }
//            .navigationTitle("Bütün Filiallar")
//            .listStyle(InsetGroupedListStyle())
//        }
//    }
//}
//
//// ==================== Branch Model ====================
//struct Branch {
//    let name: String
//    let manager: String
//    let address: String
//    let phone: String
//}

struct Profil: View {
    @State private var showEditProfile = false
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // Profil şəkli
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: 120, height: 120)
                    .foregroundColor(.blue)
                    .clipShape(Circle())
                    .padding()
                
                // Ad və email
                Text("Zamin Orucov")
                    .font(.title)
                    .fontWeight(.bold)
                Text("zamin.h.orujov@mail.com")
                    .foregroundColor(.gray)
                Text("+994(55)334-43-21")
                    .foregroundColor(.gray)
                Spacer()
                
                // Edit düyməsi
                Button(action: {
                    showEditProfile.toggle()
                }) {
                    Text("Edit Profile")
                        .font(.headline)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .padding(.horizontal)
                }
            }
            .navigationTitle("Profile")
            .sheet(isPresented: $showEditProfile) {
                ProfileEditView()
            }
        }
    }
    struct ProfileEditView: View {
        @State private var username: String = "Zamin Orucov"
        @State private var Phonenumber: String = "+994(55)334-43-21"
        @State private var email: String = "zamin.h.orujov@mail.com"
        @State private var notifications: Bool = true
        @State private var showEditProfile = false
        @Environment(\.presentationMode) var presentationMode
        @AppStorage("isDarkMode") private var isDarkMode = false
        var body: some View {
            NavigationView {
                Form {
                    // Profil şəkli
                    Section {
                        HStack {
                            Spacer()
                            VStack {
                                Image(systemName: "person.circle.fill")
                                    .resizable()
                                    .frame(width: 100, height: 100)
                                    .foregroundColor(.blue)
                                    .clipShape(Circle())
                                    .padding()
                                
                                Button("Profil şəklini dəyiş") {
                                    // Burada şəkil seçmə funksiyası gələ bilər
                                    print("Profil şəkli dəyişmək")
                                }
                            }
                            Spacer()
                        }
                    }
                    
                    // Şəxsi məlumatlar
                    Section(header: Text("Profile Information")) {
                        TextField("Username", text: $username)
                        TextField("Telefon No", text: $Phonenumber)
                        TextField("Email", text: $email)
                            .keyboardType(.emailAddress)
                    }
                    
                    // Gizlilik ayarları
                    Section(header: Text("Privacy & Settings")) {
                        Toggle("Qaranlıq mod", isOn: $isDarkMode)
                        Toggle("Bildirimlər", isOn: $notifications)
                    }
                    //System settings
                    Section(header: Text("System Settings")) {
                        Button("İstifadəçi adın dəyiş"){}
                        Button("Şifrəni yenilə"){}
                    }
                    
                    // Əməliyyat düymələri
                    Section {
                        Button(action: {
                            print("Changes saved")
                        }) {
                            Text("Save Changes")
                                .frame(maxWidth: .infinity, alignment: .center)
                                .foregroundColor(.white)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(10)
                        }
                        
                        Button(action: {
                            print("Logged out")
                        }) {
                            Text("Log Out")
                                .frame(maxWidth: .infinity, alignment: .center)
                                .foregroundColor(.red)
                        }
                    }
                }
                .navigationTitle("Edit Profile")
            }
            .preferredColorScheme(isDarkMode ? .dark : .light)
        }
    }
}


#Preview {
    SwiftUIMain()
}
