# Akademik Çalışma Merkezi: Notion şablonu

Akademisyenler için tek sayfadan yönetilen bir Notion çalışma alanı. Projeler, tez ve kurumsal danışmanlıklar, dersler, ders notları, öğrenci değerlendirme ve makaleler birbirine bağlı on bir veritabanında tutulur.

## Neler var?

| Alan | Veritabanı | Ne işe yarar |
|---|---|---|
| Araştırma | Projeler | Fonlu ve kişisel projeler; durum panosu, zaman çizelgesi, bütçe ve rapor tarihleri |
| Araştırma | Makaleler | Fikirden yayına yayın hattı; hedef dergi, indeks, son tarih, hakem yanıt tablosu |
| Araştırma | Okuma Listesi | Okunan kaynaklar ve notları; ilgili makaleye bağlanır |
| Eğitim | Dersler | Dönemlik ders kayıtları, izlence ve haftalık plan |
| Eğitim | Ders İçerikleri | Haftalık ders notları, slaytlar, ödevler; yayın durumu ile öğrenciye açılır |
| Eğitim | Öğrenciler | Öğrenci rehberi |
| Eğitim | Ders Kayıtları | Öğrenci ile ders eşleşmesi; dönem notu ve harf notu kendiliğinden hesaplanır |
| Eğitim | Değerlendirmeler | Her sınav, ödev ve proje notu; ağırlıklı puan formülü |
| Danışmanlık | Danışmanlıklar | Tez aşamaları panosu ve kurumsal danışmanlık tablosu |
| Planlama | Görevler | Proje, makale, ders ve danışmanlığa bağlanan ortak görev listesi |
| Planlama | Toplantılar ve Görüşmeler | Toplantı notları, kararlar ve sonraki adımlar |

Ana sayfada "Bugünün panosu" bulunur: açık görevler, süren makaleler, aktif projeler, hazırlanacak ders içerikleri ve süren danışmanlıklar tek ekranda görünür.

## Not hesabı nasıl çalışır?

1. Öğrenci, **Ders Kayıtları**'nda bir derse bağlanır.
2. Her not **Değerlendirmeler**'de bir satırdır: `Puan`, `Tam Puan`, `Ağırlık (%)`.
3. `Ağırlıklı Puan = Puan / Tam Puan × Ağırlık`.
4. Ders Kayıtları'ndaki `Dönem Notu`, o kayda bağlı ağırlıklı puanların toplamıdır.
5. Ağırlıklar 100'e ulaştığında `Harf Notu` hesaplanır; ulaşmadıysa "Notlar eksik" görünür.

Örnek: vize 70 (%30), ödev 85 (%20), final 80 (%50) için dönem notu 21 + 17 + 40 = 78, harf notu CB olur.

Harf notu sınırları (90 AA, 85 BA, 80 BB, 75 CB, 70 CC, 65 DC, 60 DD, 50 FD) formülde tanımlıdır; kurumunuzun yönetmeliğine göre düzenleyin.

## Kurulum

Ayrıntılar için [docs/kurulum.md](docs/kurulum.md).

- **Yapay zekâ yardımcısı ile:** Notion MCP bağlantısı olan bir yardımcıya (ör. Claude) bu depoyu gösterip `schema/` klasöründeki tanımlarla şablonu kurmasını isteyin. İlişkiler, formüller ve görünümler eksiksiz kurulur.
- **Elle:** `csv/` klasöründeki dosyaları Notion'a içe aktarın, ardından ilişki ve formül sütunlarını [docs/yapi.md](docs/yapi.md) belgesine göre ekleyin.

## Depo içeriği

| Klasör | İçerik |
|---|---|
| `schema/veritabanlari.sql` | On bir veritabanının sütun tanımları, ilişkiler ve formüller |
| `schema/gorunumler.md` | Pano, takvim, zaman çizelgesi ve ana sayfa görünümleri |
| `sablonlar/` | Sayfa şablonları: ders notu, ödev, makale, tez danışmanlığı, kurumsal danışmanlık, toplantı notu, okuma notu, proje, ders |
| `csv/` | Elle içe aktarma için başlık satırı ve örnek kayıt içeren CSV dosyaları |
| `docs/` | Yapı ve kurulum belgeleri |

## Kişisel veri uyarısı

Öğrenciler, Ders Kayıtları ve Değerlendirmeler kişisel veri içerir. Bu veritabanlarını web'e açmayın. Öğrencilerle paylaşım için yalnızca Ders İçerikleri'ndeki "Yayınlananlar" görünümünü ya da tek tek ders notu sayfalarını yayınlayın. Depodaki tüm örnek kayıtlar kurgusaldır.

## Lisans

[MIT](LICENSE)
