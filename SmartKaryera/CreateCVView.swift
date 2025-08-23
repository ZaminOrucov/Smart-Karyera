import SwiftUI

struct CreateCVView: View {
    @State private var name = ""
    @State private var surname = ""
    @State private var email = ""
    @State private var phone = ""
    @State private var education = ""
    @State private var experience = ""
    @State private var skills = ""
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    
                    // MARK: - Başlıq
                    Text("CV Yarat")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.top, 10)
                    
                    // MARK: - Şəxsi məlumatlar
                    CVSection(title: "Şəxsi Məlumatlar") {
                        CVTextField(icon: "person.fill", placeholder: "Ad", text: $name)
                        CVTextField(icon: "person.text.rectangle", placeholder: "Soyad", text: $surname)
                        CVTextField(icon: "envelope.fill", placeholder: "Email", text: $email)
                        CVTextField(icon: "phone.fill", placeholder: "Telefon", text: $phone)
                    }
                    
                    // MARK: - Təhsil
                    CVSection(title: "Təhsil") {
                        CVTextEditor(icon: "book.fill", placeholder: "Təhsil məlumatlarınızı daxil edin", text: $education)
                    }
                    
                    // MARK: - İş Təcrübəsi
                    CVSection(title: "İş Təcrübəsi") {
                        CVTextEditor(icon: "briefcase.fill", placeholder: "İş təcrübələrinizi daxil edin", text: $experience)
                    }
                    
                    // MARK: - Bacarıqlar
                    CVSection(title: "Bacarıqlar") {
                        CVTextEditor(icon: "star.fill", placeholder: "Bacarıqlarınızı daxil edin", text: $skills)
                    }
                    
                    // MARK: - CV yarat düyməsi
                    Button(action: {
                        // CV yarat əməliyyatı
                    }) {
                        Text("CV Yarat")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(14)
                            .shadow(radius: 5)
                    }
                }
                .padding()
            }
            .navigationBarHidden(true)
        }
    }
}

// MARK: - Custom Components

struct CVSection<Content: View>: View {
    let title: String
    let content: Content
    
    init(title: String, @ViewBuilder content: () -> Content) {
        self.title = title
        self.content = content()
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(title)
                .font(.title3)
                .fontWeight(.semibold)
                .padding(.bottom, 4)
            
            VStack(spacing: 12) {
                content
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(16)
            .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
        }
    }
}

struct CVTextField: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .foregroundColor(.gray)
            TextField(placeholder, text: $text)
                .textFieldStyle(PlainTextFieldStyle())
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.05), radius: 3, x: 0, y: 2)
    }
}

struct CVTextEditor: View {
    let icon: String
    let placeholder: String
    @Binding var text: String
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(.gray)
                Text(placeholder)
                    .foregroundColor(.gray)
                    .font(.subheadline)
            }
            TextEditor(text: $text)
                .frame(height: 100)
                .padding(6)
                .background(Color.white)
                .cornerRadius(12)
                .shadow(color: .black.opacity(0.05), radius: 3, x: 0, y: 2)
        }
    }
}
#Preview {
    CreateCVView()
}
