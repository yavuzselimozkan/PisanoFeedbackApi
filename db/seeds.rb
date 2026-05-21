# db/seeds.rb

puts "Eski veriler temizleniyor..."
Feedback.destroy_all

puts "Örnek geri bildirimler (Seed Data) oluşturuluyor..."

feedbacks = [
  {
    customer_name: "Ayşe Yılmaz",
    email: "ayse.yilmaz@example.com",
    channel: "web",
    rating: 5,
    comment: "Arayüz çok kullanıcı dostu, işlemlerimi saniyeler içinde hallettim. Harika bir deneyimdi!",
    status: "reviewed"
  },
  {
    customer_name: "Mehmet Demir",
    email: "mehmet.d@example.com",
    channel: "mobile",
    rating: 2,
    comment: "Mobil uygulamada ödeme adımına geçerken sürekli donuyor. Acilen düzeltilmesi gerekiyor.",
    status: "new"
  },
  {
    customer_name: "Zeynep Kaya",
    email: "zeynepkaya88@example.com",
    channel: "email",
    rating: 4,
    comment: "Müşteri hizmetleriniz çok ilgiliydi ancak mailime dönüş yapılması biraz uzun sürdü.",
    status: "reviewed"
  },
  {
    customer_name: "Caner Şahin",
    email: nil, # E-posta opsiyoneldi
    channel: "sms",
    rating: 1,
    comment: "Bana sürekli kampanya SMS'i atmayı bırakın lütfen, rahatsız oluyorum.",
    status: "archived"
  },
  {
    customer_name: "Elif Çelik",
    email: "elifcelik@example.com",
    channel: "web",
    rating: 5,
    comment: "Karanlık tema (Dark mode) seçeneği gerçekten çok şık olmuş. Göz yormuyor, tebrikler.",
    status: "new"
  },
  {
    customer_name: "Burak Öz",
    email: "burak.oz@example.com",
    channel: "mobile",
    rating: 3,
    comment: "Uygulama fena değil ama aradığım ürünleri bulurken arama filtresi çok yetersiz kalıyor.",
    status: "reviewed"
  },
  {
    customer_name: "Selin Yücel",
    email: "syucel@example.com",
    channel: "web",
    rating: 4,
    comment: "Teslimat hızınız muazzam. Sadece kargo paketlemesi biraz daha özenli olabilirdi.",
    status: "archived"
  },
  {
    customer_name: "Ozan Tekin",
    email: nil,
    channel: "email",
    rating: 2,
    comment: "Şifremi unuttum maili talep ediyorum ama 2 saattir gelen kutuma hiçbir şey düşmedi.",
    status: "new"
  },
  {
    customer_name: "Cemre Yıldız",
    email: "cemre.yildiz@example.com",
    channel: "sms",
    rating: 5,
    comment: "Doğum günüm için gönderdiğiniz indirim kodu ve kutlama mesajı beni çok mutlu etti, teşekkürler!",
    status: "reviewed"
  },
  {
    customer_name: "Kerem Arslan",
    email: "keremarslan@example.com",
    channel: "mobile",
    rating: 1,
    comment: "Son güncellemeden sonra uygulamaya giriş yapamıyorum, sürekli atıyor. Acil çözüm bekliyorum.",
    status: "new"
  },
  {
    customer_name: "Büşra Doğan",
    email: "busradogan@example.com",
    channel: "web",
    rating: 5,
    comment: "Site çok hızlı çalışıyor. Aradığım her bilgiye anında ulaşabiliyorum, emeğinize sağlık.",
    status: "reviewed"
  },
  {
    customer_name: "Hakan Çetin",
    email: "hakan.cetin@example.com",
    channel: "email",
    rating: 3,
    comment: "Fiyatlarınız rakiplerinize göre biraz yüksek kalmaya başladı. Kampanyaları artırmalısınız.",
    status: "new"
  },
  {
    customer_name: "Gizem Kurt",
    email: "gizemkurt@example.com",
    channel: "mobile",
    rating: 4,
    comment: "Yeni eklenen özellikleri çok beğendim fakat menü yerleşimi biraz kafa karıştırıcı olmuş.",
    status: "reviewed"
  },
  {
    customer_name: "Tolga Işık",
    email: "tolga.isik@example.com",
    channel: "web",
    rating: 2,
    comment: "Canlı destek hattınızdaki asistan sorularımı anlamıyor, sürekli aynı otomatik cevapları veriyor.",
    status: "archived"
  },
  {
    customer_name: "Ece Korkmaz",
    email: "ecekorkmaz@example.com",
    channel: "sms",
    rating: 5,
    comment: "Kargomun adım adım nerede olduğunu SMS ile bildirmeniz harika bir özellik, çok güven verici.",
    status: "new"
  }
]

# create! metodu, eğer validasyonlardan geçemeyen bir veri varsa sessizce başarısız olmak yerine terminalde hata fırlatır.
feedbacks.each do |feedback_data|
  Feedback.create!(feedback_data)
end

puts "✅ Başarıyla #{Feedback.count} adet geri bildirim oluşturuldu!"