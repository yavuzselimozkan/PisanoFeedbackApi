# Pisano Feedback API (Backend)

Bu proje, Pisano Feedback API'sinin backend servisidir. Ruby on Rails ile geliştirilmiş olup, veritabanı olarak PostgreSQL kullanılmaktadır. Proje, geliştirme ve dağıtım süreçlerini kolaylaştırmak adına Docker ve Docker Compose ile tamamen konteynerize edilmiştir.

## 🚀 Kullanılan Teknolojiler

- **Ruby on Rails** (~> 8.1.3)
- **PostgreSQL** (Veritabanı)
- **Docker & Docker Compose** (Konteynerizasyon)
- **RSpec** (Birim ve Entegrasyon Testleri)
- **Rswag** (Swagger / OpenAPI Dokümantasyonu)
- **Blueprinter** (JSON Serializer)

---

## 🛠️ Kurulum ve Çalıştırma

Projeyi yerel ortamınızda çalıştırmak için aşağıdaki adımları izleyebilirsiniz. Docker kullanarak veritabanını çok hızlı bir şekilde ayağa kaldırabilirsiniz.

### 1. Çevresel Değişkenleri Ayarlama (`.env`)

Projenin veritabanı bağlantısı ve diğer yapılandırmaları için kök dizinde `.env` adlı bir dosya oluşturmanız gerekmektedir. Projenin kök dizininde yer alan `.env` dosyanızı aşağıdaki gibi yapılandırabilirsiniz:

```env
DB_USERNAME=postgres
DB_PASSWORD=your_password
DB_HOST=your_host
```

*Not: Eğer Docker üzerinden veritabanını kullanacaksanız veya farklı bir ortamda çalıştıracaksanız, bu değerleri kendi ortamınıza göre güncelleyebilirsiniz.*

### 2. Veritabanını Docker ile Ayağa Kaldırma (`docker-compose.yml`)

Projede PostgreSQL veritabanı için hazır bir `docker-compose.yml` dosyası bulunmaktadır. Veritabanını yerel makinenizde kurmaya gerek kalmadan aşağıdaki komutla çalıştırabilirsiniz:

```bash
docker-compose up -d
```

Bu komut:
- `postgres:15-alpine` imajını indirir.
- 5433 portunu dışarı açar (Uygulamanız veritabanına bağlanırken `localhost:5433` olarak veya varsayılan yapılandırmanıza göre ayarlanmış porttan bağlanabilir).
- `.env` dosyanızdaki `DB_USERNAME` ve `DB_PASSWORD` değerlerini kullanarak veritabanını başlatır.
- Veri kaybını önlemek için `postgres_data` adında bir Docker Volume kullanır.

### 3. Uygulamayı Çalıştırma (Geliştirme Ortamı)

Ruby ve Rails'in kurulu olduğu makinenizde, bağımlılıkları yüklemek ve projeyi başlatmak için şu adımları izleyin:

```bash
# Gerekli Ruby gem'lerini yükleyin
bundle install

# Veritabanını oluşturun, migration'ları çalıştırın ve seed data'yı kurun.
rails db:create
rails db:migrate
rails db:seed

# Rails sunucusunu başlatın
rails server
```

Uygulama başarıyla çalıştığında, `http://localhost:3000` adresinden erişebilirsiniz.

---

## 🐳 Dockerfile ile Production Kurulumu

Projenin içerisinde üretime (production) hazır, optimize edilmiş bir `Dockerfile` bulunmaktadır. Bu Dockerfile:
- Çok aşamalı (multi-stage) build mimarisi kullanarak son imaj boyutunu küçültür.
- `bootsnap` kullanarak boot süresini hızlandırır.
- Güvenlik için uygulamayı non-root (`rails`) kullanıcısı ile çalıştırır.
- Thruster web sunucusu (Puma ile birlikte) kullanarak yayın yapar.

Projeyi tamamen Docker üzerinden (hem uygulama hem de veritabanı) production modunda build edip çalıştırmak isterseniz:

```bash
docker build -t pisano_feedback_api .
docker run -d -p 80:80 -e RAILS_MASTER_KEY=<sizin_master_key_degeriniz> --name pisano_feedback_api pisano_feedback_api
```

---

## 📚 API Dokümantasyonu (Swagger)

Projeye ait API dokümantasyonu **Rswag** kullanılarak Swagger ile oluşturulmuştur. Swagger UI üzerinden API endpoint'lerini test edebilir ve inceleyebilirsiniz.

Uygulamayı başlattıktan sonra Swagger arayüzüne şu adresten ulaşabilirsiniz:
👉 `http://localhost:3000/api-docs`

Swagger dokümantasyonunu güncellemek (örneğin RSpec testlerine yeni özellikler ekledikten sonra) için:
```bash
rails rswag:specs:swaggerize
```

---

## ✅ Testleri Çalıştırma

Birim ve entegrasyon testleri **RSpec** ile yazılmıştır. Testleri çalıştırmak için:

```bash
bundle exec rspec
```
