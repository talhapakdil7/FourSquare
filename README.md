# FourSquare

**FourSquare**, kullanıcıların yakınlarındaki mekanları keşfedebildiği, detaylarını görüntüleyebildiği ve kendi mekanlarını ekleyebildiği bir harita tabanlı iOS uygulamasıdır.  
Uygulama **UIKit** kullanılarak geliştirilmiş olup, **Parse (Back4App)** servisi ile veri saklama, kullanıcı yönetimi ve medya depolama işlemleri sağlar.

---

## Özellikler
- **Kullanıcı Girişi/Kayıt:** Parse Authentication ile kullanıcı kaydı ve oturum açma işlemleri.  
- **Mekan Ekleme:** Kullanıcılar mekan adı, türü, atmosferi ve görseli belirterek yeni bir mekan ekleyebilir.  
- **Harita Üzerinde Gösterim:** MapKit ile kullanıcı konumu ve eklenmiş mekanlar harita üzerinde pin olarak gösterilir.  
- **Detay Sayfası:** Seçilen mekanın adı, türü, atmosferi ve fotoğrafı ayrı bir sayfada detaylı olarak görüntülenir.  
- **Navigation Controller:** Ekranlar arasında geçişte otomatik “geri” butonu ve üst çubuk yönetimi.  
- **Veri Saklama:** Mekan bilgileri Parse Server üzerinde tutulur, gerçek zamanlı olarak güncellenir.  

---

## Teknolojiler
- **UIKit:** Uygulama arayüzü ve kullanıcı etkileşimi.  
- **MapKit & CoreLocation:** Konum verisi, harita görünümü ve pin ekleme.  
- **Parse (Back4App):**  
  - **Authentication:** Kullanıcı girişi ve kayıt işlemleri.  
  - **Database:** Mekan verilerinin bulutta saklanması.  
  - **File Storage:** Mekan fotoğraflarının depolanması.  
- **Swift Package Manager:** Parse SDK entegrasyonu.  
