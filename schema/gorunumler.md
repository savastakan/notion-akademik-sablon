# Görünümler

Her veritabanının varsayılan tablo görünümüne ek olarak aşağıdaki görünümler tanımlıdır. "Yapılandırma" sütunu, Notion MCP sunucusundaki `create-view` aracının görünüm dilidir; elle kurarken aynı süzgeç, sıralama ve gruplamayı Notion arayüzünden seçebilirsiniz.

## Veritabanı görünümleri

| Veritabanı | Görünüm | Tür | Yapılandırma |
|---|---|---|---|
| Projeler | Durum Panosu | board | `GROUP BY "Durum" BY OPTION SHOW EMPTY; SHOW "Proje Adı", "Tür", "Rol", "Bitiş"` |
| Projeler | Zaman Çizelgesi | timeline | `TIMELINE BY "Başlangıç" TO "Bitiş"; SHOW "Proje Adı", "Durum"` |
| Makaleler | Yayın Hattı | board | `GROUP BY "Durum" BY OPTION SHOW EMPTY; SHOW "Başlık", "Hedef Dergi / Konferans", "Son Tarih", "Öncelik"` |
| Makaleler | Son Tarihler | calendar | `CALENDAR BY "Son Tarih"` |
| Makaleler | Yayın Listesi | table | `FILTER "Durum" IN ("Kabul Edildi", "Yayınlandı"); SORT BY "Yayın Yılı" DESC; SHOW "Başlık", "Tür", "Hedef Dergi / Konferans", "İndeks", "Çeyreklik", "Yayın Yılı", "DOI"` |
| Görevler | Pano | board | `GROUP BY "Durum" BY OPTION SHOW EMPTY; SHOW "Görev", "Alan", "Öncelik", "Son Tarih"` |
| Görevler | Takvim | calendar | `CALENDAR BY "Son Tarih"` |
| Ders İçerikleri | Yayınlananlar | gallery | `FILTER "Yayın Durumu" = "Yayınlandı"; SORT BY "Hafta" ASC; SHOW "Başlık", "Ders", "Hafta", "Tür"; CARD SIZE medium` |
| Ders İçerikleri | Hazırlık Panosu | board | `GROUP BY "Yayın Durumu" BY OPTION SHOW EMPTY; SHOW "Başlık", "Ders", "Hafta", "Tür"` |
| Danışmanlıklar | Tez Aşamaları | board | `FILTER "Tür" IN ("Doktora Tezi", "Yüksek Lisans Tezi", "Lisans Bitirme Projesi"); GROUP BY "Aşama" SHOW EMPTY; SHOW "Konu", "Öğrenci", "Tür", "Sonraki Görüşme"` |
| Danışmanlıklar | Kurumsal Danışmanlıklar | table | `FILTER "Tür" IN ("Sanayi / Kurumsal", "Hakemlik / Bilirkişilik"); SHOW "Konu", "Kurum / Kişi", "Durum", "Başlangıç", "Hedef Bitiş", "Ücret"` |
| Ders Kayıtları | Not Çizelgesi | table | `GROUP BY "Ders"; SORT BY "Kayıt" ASC; SHOW "Kayıt", "Öğrenci", "Dönem Notu", "Toplam Ağırlık (%)", "Harf Notu", "Devamsızlık (saat)", "Durum"` |
| Değerlendirmeler | Notlandırılacaklar | table | `FILTER "Durum" IN ("Bekliyor", "Değerlendiriliyor"); SORT BY "Tarih" ASC; SHOW "Değerlendirme", "Kayıt", "Tür", "Puan", "Tam Puan", "Ağırlık (%)", "Durum"` |
| Toplantılar ve Görüşmeler | Takvim | calendar | `CALENDAR BY "Tarih"` |
| Okuma Listesi | Okuma Panosu | board | `GROUP BY "Durum" BY OPTION SHOW EMPTY; SHOW "Kaynak", "Yazarlar", "Yıl", "Önem"` |

## Ana sayfadaki bağlı görünümler ("Bugünün panosu")

Ana sayfaya, sırasıyla aşağıdaki bağlı tablo görünümleri eklenir.

| Kaynak | Görünüm | Yapılandırma |
|---|---|---|
| Görevler | Açık Görevler | `FILTER "Durum" != "Tamamlandı"; SORT BY "Son Tarih" ASC; SHOW "Görev", "Durum", "Öncelik", "Alan", "Son Tarih"` |
| Makaleler | Süren Makaleler | `FILTER "Durum" IN ("Deney / Analiz", "Yazım", "İç Değerlendirme", "Gönderildi", "Revizyon"); SORT BY "Son Tarih" ASC; SHOW "Başlık", "Durum", "Hedef Dergi / Konferans", "Son Tarih", "Öncelik"` |
| Projeler | Aktif Projeler | `FILTER "Durum" IN ("Başvuru Hazırlığı", "Değerlendirmede", "Devam Ediyor", "Raporlama"); SORT BY "Bitiş" ASC; SHOW "Proje Adı", "Durum", "Tür", "Rol", "Sonraki Rapor Tarihi", "Bitiş"` |
| Ders İçerikleri | Hazırlanacak Ders İçerikleri | `FILTER "Yayın Durumu" != "Yayınlandı"; SORT BY "Tarih" ASC; SHOW "Başlık", "Ders", "Hafta", "Tür", "Yayın Durumu", "Tarih"` |
| Danışmanlıklar | Süren Danışmanlıklar | `FILTER "Durum" IN ("Planlandı", "Devam Ediyor", "Beklemede"); SORT BY "Sonraki Görüşme" ASC; SHOW "Konu", "Tür", "Durum", "Aşama", "Öğrenci", "Sonraki Görüşme"` |
