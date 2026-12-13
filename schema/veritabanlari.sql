-- Akademik Çalışma Merkezi: veritabanı şemaları
--
-- Bu dosya Notion MCP sunucusunun "create-database" aracının kabul ettiği
-- DDL sözdizimiyle yazılmıştır (standart SQL değildir).
-- Sıra önemlidir: ilişki kuran tablo, hedef tablodan sonra oluşturulmalıdır.
-- {{...}} yer tutucularını, ilgili veritabanı oluşturulduğunda dönen
-- veri kaynağı kimliğiyle (collection:// adresindeki UUID) değiştirin.

-- 1. Projeler  ->  {{PROJELER}}
CREATE TABLE (
  "Proje Adı" TITLE,
  "Durum" STATUS('Fikir':gray:to_do, 'Başvuru Hazırlığı':yellow:to_do, 'Değerlendirmede':orange:in_progress, 'Devam Ediyor':blue:in_progress, 'Raporlama':purple:in_progress, 'Tamamlandı':green:complete, 'Reddedildi':red:complete),
  "Tür" SELECT('TÜBİTAK':red, 'BAP':orange, 'AB / Uluslararası':blue, 'Sanayi İş Birliği':green, 'Kurum İçi':purple, 'Kişisel Araştırma':gray),
  "Rol" SELECT('Yürütücü':blue, 'Araştırmacı':green, 'Danışman':purple, 'Bursiyer':gray),
  "Öncelik" SELECT('Yüksek':red, 'Orta':yellow, 'Düşük':green),
  "Fon Kaynağı" RICH_TEXT,
  "Proje No" RICH_TEXT,
  "Bütçe" NUMBER FORMAT 'lira',
  "Başlangıç" DATE,
  "Bitiş" DATE,
  "Sonraki Rapor Tarihi" DATE,
  "Ekip" RICH_TEXT,
  "Bağlantı" URL,
  "Özet" RICH_TEXT
);

-- 2. Dersler  ->  {{DERSLER}}
CREATE TABLE (
  "Ders Adı" TITLE,
  "Ders Kodu" RICH_TEXT,
  "Dönem" SELECT('2026-2027 Güz':orange, '2026-2027 Bahar':green, '2026-2027 Yaz':yellow),
  "Düzey" SELECT('Lisans':blue, 'Yüksek Lisans':purple, 'Doktora':red),
  "Durum" STATUS('Planlanıyor':gray:to_do, 'Devam Ediyor':blue:in_progress, 'Notlandırma':orange:in_progress, 'Tamamlandı':green:complete),
  "Kredi" NUMBER,
  "AKTS" NUMBER,
  "Gün ve Saat" RICH_TEXT,
  "Derslik" RICH_TEXT,
  "Ofis Saati" RICH_TEXT,
  "İzlence" URL,
  "Ders Sayfası" URL,
  "Değerlendirme Planı" RICH_TEXT COMMENT 'Örn. Vize %30, Ödev %20, Final %50'
);

-- 3. Öğrenciler  ->  {{OGRENCILER}}
CREATE TABLE (
  "Ad Soyad" TITLE,
  "Öğrenci No" RICH_TEXT,
  "E-posta" EMAIL,
  "Program" RICH_TEXT,
  "Düzey" SELECT('Lisans':blue, 'Yüksek Lisans':purple, 'Doktora':red),
  "Durum" SELECT('Aktif':green, 'Mezun':blue, 'Ayrıldı':gray),
  "Notlar" RICH_TEXT
);

-- 4. Danışmanlıklar  ->  {{DANISMANLIKLAR}}
CREATE TABLE (
  "Konu" TITLE,
  "Tür" SELECT('Doktora Tezi':red, 'Yüksek Lisans Tezi':purple, 'Lisans Bitirme Projesi':blue, 'Akademik Danışmanlık':gray, 'Sanayi / Kurumsal':green, 'Hakemlik / Bilirkişilik':orange),
  "Durum" STATUS('Görüşülüyor':gray:to_do, 'Planlandı':yellow:to_do, 'Devam Ediyor':blue:in_progress, 'Beklemede':orange:in_progress, 'Tamamlandı':green:complete, 'İptal':red:complete),
  "Aşama" SELECT('Konu Belirleme':gray, 'Tez Önerisi':yellow, 'Literatür':orange, 'Deney / Uygulama':blue, 'Tez İzleme (TİK)':purple, 'Yazım':pink, 'Savunma':red, 'Teslim Edildi':green) COMMENT 'Tez danışmanlıkları için',
  "Öğrenci" RELATION('{{OGRENCILER}}', DUAL 'Danışmanlıklar'),
  "Kurum / Kişi" RICH_TEXT COMMENT 'Kurumsal danışmanlıklarda müşteri',
  "İletişim E-postası" EMAIL,
  "Başlangıç" DATE,
  "Hedef Bitiş" DATE,
  "Sonraki Görüşme" DATE,
  "Ücret" NUMBER FORMAT 'lira',
  "Sözleşme / Belge" URL,
  "Notlar" RICH_TEXT
);

-- 5. Ders İçerikleri  ->  {{DERS_ICERIKLERI}}
CREATE TABLE (
  "Başlık" TITLE,
  "Ders" RELATION('{{DERSLER}}', DUAL 'Ders İçerikleri'),
  "Hafta" NUMBER,
  "Tarih" DATE,
  "Tür" SELECT('Ders Notu':blue, 'Slayt':purple, 'Laboratuvar':green, 'Ödev':orange, 'Okuma':yellow, 'Video':pink, 'Sınav':red, 'Duyuru':gray),
  "Yayın Durumu" STATUS('Taslak':gray:to_do, 'Hazırlanıyor':yellow:in_progress, 'Yayına Hazır':blue:in_progress, 'Yayınlandı':green:complete),
  "Teslim Tarihi" DATE COMMENT 'Ödev ve laboratuvarlar için',
  "Dosyalar" FILES,
  "Bağlantı" URL,
  "Konu Etiketleri" MULTI_SELECT('Giriş':gray, 'Teori':blue, 'Uygulama':green, 'Tekrar':yellow)
);

-- 6. Ders Kayıtları  ->  {{DERS_KAYITLARI}}
CREATE TABLE (
  "Kayıt" TITLE COMMENT 'Örn. Ayşe Yılmaz - BLM101',
  "Öğrenci" RELATION('{{OGRENCILER}}', DUAL 'Ders Kayıtları'),
  "Ders" RELATION('{{DERSLER}}', DUAL 'Kayıtlı Öğrenciler'),
  "Devamsızlık (saat)" NUMBER,
  "Durum" SELECT('Kayıtlı':blue, 'Geçti':green, 'Kaldı':red, 'Devamsız':orange, 'Çekildi':gray),
  "Not" RICH_TEXT
);

-- 7. Makaleler  ->  {{MAKALELER}}
CREATE TABLE (
  "Başlık" TITLE,
  "Durum" STATUS('Fikir':gray:to_do, 'Literatür Taraması':brown:to_do, 'Deney / Analiz':yellow:in_progress, 'Yazım':orange:in_progress, 'İç Değerlendirme':pink:in_progress, 'Gönderildi':blue:in_progress, 'Revizyon':purple:in_progress, 'Kabul Edildi':green:complete, 'Yayınlandı':green:complete, 'Reddedildi':red:complete),
  "Tür" SELECT('Dergi Makalesi':blue, 'Konferans Bildirisi':purple, 'Kitap Bölümü':brown, 'Derleme':orange, 'Ön Baskı':gray),
  "Hedef Dergi / Konferans" RICH_TEXT,
  "İndeks" MULTI_SELECT('SCI-E':red, 'SSCI':orange, 'AHCI':yellow, 'ESCI':green, 'Scopus':blue, 'TR Dizin':purple, 'Diğer':gray),
  "Çeyreklik" SELECT('Q1':green, 'Q2':blue, 'Q3':yellow, 'Q4':orange),
  "Yazarlar" RICH_TEXT,
  "Yazar Rolüm" SELECT('Birinci Yazar':blue, 'Sorumlu Yazar':purple, 'Ortak Yazar':gray),
  "Öncelik" SELECT('Yüksek':red, 'Orta':yellow, 'Düşük':green),
  "Proje" RELATION('{{PROJELER}}', DUAL 'Makaleler'),
  "Son Tarih" DATE COMMENT 'Gönderim ya da revizyon son tarihi',
  "Gönderim Tarihi" DATE,
  "Karar Tarihi" DATE,
  "Yayın Yılı" NUMBER,
  "DOI" URL,
  "Taslak" URL COMMENT 'Overleaf, Google Docs vb.',
  "Kod ve Veri" URL,
  "Anahtar Kelimeler" RICH_TEXT
);

-- 8. Değerlendirmeler  ->  {{DEGERLENDIRMELER}}
CREATE TABLE (
  "Değerlendirme" TITLE COMMENT 'Örn. Vize - Ayşe Yılmaz',
  "Kayıt" RELATION('{{DERS_KAYITLARI}}', DUAL 'Değerlendirmeler'),
  "Tür" SELECT('Vize':blue, 'Final':red, 'Bütünleme':orange, 'Ödev':green, 'Kısa Sınav':yellow, 'Proje':purple, 'Laboratuvar':pink, 'Sunum':brown, 'Katılım':gray),
  "Puan" NUMBER,
  "Tam Puan" NUMBER COMMENT 'Genellikle 100',
  "Ağırlık (%)" NUMBER COMMENT 'Dönem notuna katkı yüzdesi',
  "Ağırlıklı Puan" FORMULA('if(empty(prop("Puan")) or empty(prop("Tam Puan")) or empty(prop("Ağırlık (%)")), 0, round(prop("Puan") / prop("Tam Puan") * prop("Ağırlık (%)") * 100) / 100)'),
  "Tarih" DATE,
  "Durum" STATUS('Bekliyor':gray:to_do, 'Değerlendiriliyor':yellow:in_progress, 'Değerlendirildi':blue:complete, 'İlan Edildi':green:complete),
  "Geri Bildirim" RICH_TEXT,
  "Dosya" FILES
);

-- 9. Görevler  ->  {{GOREVLER}}
CREATE TABLE (
  "Görev" TITLE,
  "Durum" STATUS('Yapılacak':gray:to_do, 'Bu Hafta':yellow:to_do, 'Yapılıyor':blue:in_progress, 'Beklemede':orange:in_progress, 'Tamamlandı':green:complete),
  "Öncelik" SELECT('Yüksek':red, 'Orta':yellow, 'Düşük':green),
  "Alan" SELECT('Proje':blue, 'Makale':purple, 'Ders':orange, 'Danışmanlık':green, 'İdari':gray, 'Kişisel':pink),
  "Son Tarih" DATE,
  "Proje" RELATION('{{PROJELER}}', DUAL 'Görevler'),
  "Makale" RELATION('{{MAKALELER}}', DUAL 'Görevler'),
  "Ders" RELATION('{{DERSLER}}', DUAL 'Görevler'),
  "Danışmanlık" RELATION('{{DANISMANLIKLAR}}', DUAL 'Görevler'),
  "Not" RICH_TEXT
);

-- 10. Toplantılar ve Görüşmeler  ->  {{TOPLANTILAR}}
CREATE TABLE (
  "Başlık" TITLE,
  "Tarih" DATE,
  "Tür" SELECT('Proje Toplantısı':blue, 'Danışmanlık Görüşmesi':green, 'Tez Görüşmesi':purple, 'Öğrenci Görüşmesi':orange, 'Jüri / Savunma':red, 'Bölüm / Kurul':gray),
  "Proje" RELATION('{{PROJELER}}', DUAL 'Toplantılar'),
  "Danışmanlık" RELATION('{{DANISMANLIKLAR}}', DUAL 'Görüşmeler'),
  "Katılımcılar" RICH_TEXT,
  "Kararlar" RICH_TEXT,
  "Sonraki Adımlar" RICH_TEXT
);

-- 11. Okuma Listesi  ->  {{OKUMA_LISTESI}}
CREATE TABLE (
  "Kaynak" TITLE,
  "Yazarlar" RICH_TEXT,
  "Yıl" NUMBER,
  "Yayın Yeri" RICH_TEXT,
  "Durum" STATUS('Okunacak':gray:to_do, 'Okunuyor':blue:in_progress, 'Okundu':green:complete),
  "Önem" SELECT('Temel Kaynak':red, 'İlgili':yellow, 'Arka Plan':gray),
  "Etiketler" MULTI_SELECT('Yöntem':blue, 'Veri Kümesi':green, 'Derleme':orange, 'Karşılaştırma':purple),
  "İlgili Makale" RELATION('{{MAKALELER}}', DUAL 'Kaynaklar'),
  "Bağlantı" URL,
  "Ana Fikir" RICH_TEXT
);

-- ---------------------------------------------------------------------
-- Tablolar oluşturulduktan sonra ("update-data-source" aracıyla)
-- ---------------------------------------------------------------------

-- Ders Kayıtları: dönem notu toplamları (önce bu iki sütun)
ADD COLUMN "Dönem Notu" ROLLUP('Değerlendirmeler', 'Ağırlıklı Puan', 'sum');
ADD COLUMN "Toplam Ağırlık (%)" ROLLUP('Değerlendirmeler', 'Ağırlık (%)', 'sum');

-- Ders Kayıtları: harf notu (yukarıdaki iki sütundan sonra, ayrı çağrıda)
ADD COLUMN "Harf Notu" FORMULA('if(prop("Toplam Ağırlık (%)") < 100, "Notlar eksik", ifs(prop("Dönem Notu") >= 90, "AA", prop("Dönem Notu") >= 85, "BA", prop("Dönem Notu") >= 80, "BB", prop("Dönem Notu") >= 75, "CB", prop("Dönem Notu") >= 70, "CC", prop("Dönem Notu") >= 65, "DC", prop("Dönem Notu") >= 60, "DD", prop("Dönem Notu") >= 50, "FD", "FF"))');

-- Dersler: kayıtlı öğrenci sayısı
ADD COLUMN "Öğrenci Sayısı" ROLLUP('Kayıtlı Öğrenciler', 'Kayıt', 'count');
