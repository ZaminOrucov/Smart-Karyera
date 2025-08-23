import SwiftUI

struct News: Identifiable {
    let id = UUID()
    let title: String
    let description: String
    let date: String
    let category: String
    let image: String
}

struct NewsView: View {
    let newsList: [News] = [
        News(title: "Yeni Karyera Təlimləri Başladı",
             description: "2025-ci ilin payız sessiyası üçün yeni təlim proqramları başladı. İndi qeydiyyatdan keçin.",
             date: "20 Avqust 2025",
             category: "Təlim",
             image: "təlim"),
        
        News(title: "İş Yarmarkası",
             description: "Bakı Expo Mərkəzində keçiriləcək iş yarmarkasında yüzlərlə vakansiya sizi gözləyir.",
             date: "18 Avqust 2025",
             category: "Tədbir",
             image: "əməkyarmarkasi"),
        
        News(title: "CV Yarat Platforması Açıldı",
             description: "Artıq platformamızda öz CV-nizi yaratmaq və PDF kimi yükləmək mümkündür.",
             date: "15 Avqust 2025",
             category: "Xəbər",
             image: "cvyarat")
    ]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    ForEach(newsList) { news in
                        NavigationLink(destination: NewsDetailView(news: news)) {
                            NewsCard(news: news)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                }
                .padding()
            }
            .navigationTitle("Son Xəbərlər")
        }
    }
}

struct NewsCard: View {
    let news: News
    
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            // Şəkil
            Image(news.image)
                .resizable()
                .scaledToFill()
                .frame(height: 180)
                .clipped()
                .cornerRadius(14)
            
            // Başlıq
            Text(news.title)
                .font(.headline)
                .foregroundColor(.primary)
            
            // Qısa mətn
            Text(news.description)
                .font(.subheadline)
                .foregroundColor(.secondary)
                .lineLimit(2)
            
            // Tarix və Kateqoriya
            HStack {
                Text(news.date)
                    .font(.caption)
                    .foregroundColor(.gray)
                Spacer()
                Text(news.category)
                    .font(.caption2)
                    .fontWeight(.semibold)
                    .padding(.vertical, 4)
                    .padding(.horizontal, 8)
                    .background(Color.blue.opacity(0.1))
                    .foregroundColor(.blue)
                    .cornerRadius(8)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(16)
        .shadow(color: .black.opacity(0.05), radius: 5, x: 0, y: 3)
    }
}

struct NewsDetailView: View {
    let news: News
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                Image(news.image)
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(12)
                
                Text(news.title)
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text(news.date)
                    .font(.caption)
                    .foregroundColor(.gray)
                
                Text(news.description)
                    .font(.body)
                    .foregroundColor(.primary)
                    .padding(.top, 4)
            }
            .padding()
        }
        .navigationTitle("Xəbər")
        .navigationBarTitleDisplayMode(.inline)
    }
}
