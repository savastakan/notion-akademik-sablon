# Kurulum

## Yol 1: Yapay zekâ yardımcısı ve Notion MCP ile

Bu şablon, Notion'ın MCP sunucusu üzerinden kurulmuştur ve aynı adımlarla yeniden kurulabilir. Notion bağlantısı olan bir yardımcıya (ör. Claude) şu isteği verin:

> Bu depodaki `schema/veritabanlari.sql`, `schema/gorunumler.md` ve `sablonlar/` klasörünü kullanarak Notion'da "Akademik Çalışma Merkezi" şablonunu kur.

Yardımcının izleyeceği sıra:

1. "Akademik Çalışma Merkezi" adında boş bir ana sayfa oluşturur.
2. `schema/veritabanlari.sql` içindeki on bir tabloyu dosyadaki sırayla ana sayfanın altında oluşturur. Her tablo oluşturulduğunda dönen veri kaynağı kimliğini sonraki tablolardaki `{{...}}` yer tutucularına yazar.
3. Dosyanın sonundaki `ADD COLUMN` satırlarını uygular. `Harf Notu` formülü, iki toplama sütunu eklendikten sonra ayrı bir çağrıyla eklenmelidir.
4. `sablonlar/` klasöründeki her dosyayı, dosyanın başında yazan veritabanına sayfa şablonu olarak ekler.
5. `schema/gorunumler.md` içindeki görünümleri oluşturur ve ana sayfayı düzenler.

## Yol 2: Elle, CSV içe aktararak

1. Notion'da boş bir sayfa açın ve adını "Akademik Çalışma Merkezi" yapın.
2. `csv/` klasöründeki her dosya için sayfada `/csv` yazıp dosyayı içe aktarın. Her dosya ayrı bir veritabanı olur.
3. Sütun türlerini [`schema/veritabanlari.sql`](../schema/veritabanlari.sql) dosyasına göre düzeltin. CSV içe aktarmada durum, seçim ve tarih sütunları metin olarak gelebilir.
4. İlişkileri kurun. CSV'de ilişki sütunları düz metindir; her birini silip aynı adla "İlişki" türünde yeniden ekleyin ve "İki yönlü" seçeneğini açın. Tam liste [yapi.md](yapi.md) belgesindedir.
5. Hesaplanan sütunları [yapi.md](yapi.md) belgesindeki tabloya göre ekleyin.
6. Görünümleri [`schema/gorunumler.md`](../schema/gorunumler.md) belgesine göre oluşturun.
7. `sablonlar/` klasöründeki metinleri ilgili veritabanında "Yeni şablon" ile ekleyin.

Bu yol daha uzundur; ilişkiler ve formüller elle kurulur.

## Kurulumdan sonra

- "Örnek:" ile başlayan kayıtları silin.
- Dersler'deki `Dönem` seçeneklerini kendi akademik takviminize göre güncelleyin.
- `Harf Notu` formülündeki sınırları kurumunuzun yönetmeliğine göre düzenleyin.
- Para birimi sütunları (`Bütçe`, `Ücret`) Türk lirası biçimindedir; gerekirse değiştirin.

## Ders içeriklerini öğrencilerle paylaşma

1. İçeriğin `Yayın Durumu` alanını "Yayınlandı" yapın.
2. Ders İçerikleri'nde "Yayınlananlar" görünümünü açın.
3. Sağ üstten Paylaş > Yayınla ile yalnızca bu veritabanını web'e açın ve bağlantıyı öğrencilerle paylaşın.

Öğrenciler, Ders Kayıtları ve Değerlendirmeler veritabanlarını ya da ana sayfayı yayınlamayın; ana sayfa yayınlanırsa altındaki bütün veritabanları da açılır.
