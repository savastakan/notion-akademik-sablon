# Yapı

## Veritabanı ilişkileri

```mermaid
erDiagram
    PROJELER ||--o{ MAKALELER : "Proje"
    PROJELER ||--o{ GOREVLER : "Proje"
    PROJELER ||--o{ TOPLANTILAR : "Proje"
    MAKALELER ||--o{ GOREVLER : "Makale"
    MAKALELER ||--o{ OKUMA_LISTESI : "İlgili Makale"
    DERSLER ||--o{ DERS_ICERIKLERI : "Ders"
    DERSLER ||--o{ DERS_KAYITLARI : "Ders"
    DERSLER ||--o{ GOREVLER : "Ders"
    OGRENCILER ||--o{ DERS_KAYITLARI : "Öğrenci"
    OGRENCILER ||--o{ DANISMANLIKLAR : "Öğrenci"
    DERS_KAYITLARI ||--o{ DEGERLENDIRMELER : "Kayıt"
    DANISMANLIKLAR ||--o{ GOREVLER : "Danışmanlık"
    DANISMANLIKLAR ||--o{ TOPLANTILAR : "Danışmanlık"
```

Bütün ilişkiler çift yönlüdür: karşı veritabanında da aynı bağlantı sütun olarak görünür.

| Kaynak | Sütun | Hedef | Hedefteki karşılık |
|---|---|---|---|
| Danışmanlıklar | Öğrenci | Öğrenciler | Danışmanlıklar |
| Ders İçerikleri | Ders | Dersler | Ders İçerikleri |
| Ders Kayıtları | Öğrenci | Öğrenciler | Ders Kayıtları |
| Ders Kayıtları | Ders | Dersler | Kayıtlı Öğrenciler |
| Değerlendirmeler | Kayıt | Ders Kayıtları | Değerlendirmeler |
| Makaleler | Proje | Projeler | Makaleler |
| Görevler | Proje | Projeler | Görevler |
| Görevler | Makale | Makaleler | Görevler |
| Görevler | Ders | Dersler | Görevler |
| Görevler | Danışmanlık | Danışmanlıklar | Görevler |
| Toplantılar ve Görüşmeler | Proje | Projeler | Toplantılar |
| Toplantılar ve Görüşmeler | Danışmanlık | Danışmanlıklar | Görüşmeler |
| Okuma Listesi | İlgili Makale | Makaleler | Kaynaklar |

## Hesaplanan sütunlar

| Veritabanı | Sütun | Tür | Tanım |
|---|---|---|---|
| Değerlendirmeler | Ağırlıklı Puan | Formül | `Puan / Tam Puan × Ağırlık (%)`, iki ondalığa yuvarlanır; alanlardan biri boşsa 0 |
| Ders Kayıtları | Dönem Notu | Toplama (rollup) | Bağlı değerlendirmelerin `Ağırlıklı Puan` toplamı |
| Ders Kayıtları | Toplam Ağırlık (%) | Toplama (rollup) | Bağlı değerlendirmelerin `Ağırlık (%)` toplamı |
| Ders Kayıtları | Harf Notu | Formül | Toplam ağırlık 100'den küçükse "Notlar eksik", değilse dönem notuna göre harf |
| Dersler | Öğrenci Sayısı | Toplama (rollup) | Bağlı ders kayıtlarının sayısı |

Formüllerin tam metni [`schema/veritabanlari.sql`](../schema/veritabanlari.sql) dosyasının sonundadır.

## Durum akışları

| Veritabanı | Yapılacak | Sürüyor | Bitti |
|---|---|---|---|
| Projeler | Fikir, Başvuru Hazırlığı | Değerlendirmede, Devam Ediyor, Raporlama | Tamamlandı, Reddedildi |
| Makaleler | Fikir, Literatür Taraması | Deney / Analiz, Yazım, İç Değerlendirme, Gönderildi, Revizyon | Kabul Edildi, Yayınlandı, Reddedildi |
| Danışmanlıklar | Görüşülüyor, Planlandı | Devam Ediyor, Beklemede | Tamamlandı, İptal |
| Dersler | Planlanıyor | Devam Ediyor, Notlandırma | Tamamlandı |
| Ders İçerikleri | Taslak | Hazırlanıyor, Yayına Hazır | Yayınlandı |
| Değerlendirmeler | Bekliyor | Değerlendiriliyor | Değerlendirildi, İlan Edildi |
| Görevler | Yapılacak, Bu Hafta | Yapılıyor, Beklemede | Tamamlandı |
| Okuma Listesi | Okunacak | Okunuyor | Okundu |

Tez danışmanlıklarında ayrıca `Aşama` sütunu kullanılır: Konu Belirleme, Tez Önerisi, Literatür, Deney / Uygulama, Tez İzleme (TİK), Yazım, Savunma, Teslim Edildi.

## Ana sayfa düzeni

1. Kısa tanıtım kutusu
2. Üç sütunda veritabanı bağlantıları: Araştırma, Eğitim, Danışmanlık ve planlama
3. "Bugünün panosu": beş bağlı tablo görünümü (bkz. [`schema/gorunumler.md`](../schema/gorunumler.md))
4. Açılır "Nasıl kullanılır?" bölümü
