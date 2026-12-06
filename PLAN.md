# SummitTED 2027 — Platform, Çift Dilli Eğitim, QR & 50.000 Ölçekli On-Premise Master Planı (v2.2)

> **Durum:** Onaylanmış Kararlarla Güncellenmiş Mimari Plan (**Sadece Planlama — Henüz Kodlanmadı / Execute Edilmedi**)  
> **Hedef Etkinlik:** TED Üniversitesi SummitTED Kariyer ve İnovasyon Zirvesi · **24–25 Mart 2027**  
> **Hedef Ölçek:** **40.000 – 50.000 kayıtlı kullanıcı** (ön kayıt, eğitim/sınav ve etkinlik günü pik trafiği)  
> **Barındırma:** **TED Üniversitesi Kendi Sunucusu (On-Premise / Self-Hosted)**  
> **İstemciler:** Web Platformu (`/summit/`, `/summit/egitim/`, `/summit/kayit/`, `/app/`, `/dashboard/`) + **Flutter Mobil Uygulaması (Android & iOS — %100 Tüm Özelliklerle Tam Eşitlik)**

---

## 0. Kesinleşen Temel Kararlar

| # | Karar Başlığı | Kesinleşen Yaklaşım |
|---|---|---|
| **1** | **Kayıt Kapsamı** | **Herkese açık** (TEDÜ öğrencileri, tüm diğer üniversite öğrencileri, mezunlar, genç profesyoneller ve kurumsal heyetler). `@tedu.edu.tr` hesapları otomatik doğrulanmış TEDÜ rozeti alır; harici katılımcılar e-posta OTP + kurum/üniversite profili ile girer. |
| **2** | **Eğitim & Eleme** | **>= %80 başarı barajı**, **hem Türkçe (`TR`) hem İngilizce (`EN`)** hazırlanmış yüksek kaliteli **metin + interaktif grafik/diyagram** modülleri. Sonunda grafik ve vaka yorumlamasına dayalı sunucu puanlı sınav. Manuel komite darboğazı olmadan 40–50 bin kişide ölçeklenebilir tam otomatik doğrulama. |
| **3** | **Oda & Masa QR'ları** | Hibrit + **masalarda görevliden bağımsız 4'er adet fiziksel QR** (masa çevresinde 4 farklı noktada aynı anda tarama, yığılma sıfır). Açık salonlarda self-check-in; Kırmızı Zon kapısında hızlı yetki kontrolü; Yuvarlak Masa (`RT-01..04`) ve Meeting Point (`MP-01..24`) masalarında tamamen **görevliden bağımsız** 4-QR otomatik check-in + kronometre + yedek liste devri. |
| **4** | **Ek Modüller** | **19 modülün tamamı kesin kapsamda** *(Bölüm 3'te listelenen 7 çekirdek modül + 12 katılımcı, saha, medya/LED ve zirve sonrası modülü; 10 sn oturum anketi kapsam dışı bırakıldı)*. |
| **5** | **Altyapı & Mobil** | **TEDÜ On-Premise sunucusu** üzerinde **40.000–50.000 kullanıcıya optimize** yüksek performanslı Docker mimarisi (Nginx + Go/Fastify API + PostgreSQL/PgBouncer + Redis 7 + Async Queue). **Tüm özellikler Flutter Mobil Uygulamasında eksiksiz yer alır.** |

---

## 1. Giriş, Sign-Up ve Çift Dilli (TR / EN) Metin + Grafik Eğitim Sistemi

### 1.1 Herkese Açık Rol Bazlı Sign-Up & Kimlik Akışı

- **Kayıt Yöntemi:** E-posta + 6 haneli tek kullanımlık doğrulama kodu (**OTP**) veya şifre + e-posta doğrulama.
  - `@tedu.edu.tr` → Otomatik `TEDU_STUDENT` / `TEDU_ACADEMIC` etiketi.
  - Diğer `.edu.tr` / `.edu` → `EXT_STUDENT` (üniversite + fakülte + sınıf).
  - Genel e-posta → `GRADUATE / GUEST` (mezuniyet / meslek bilgisi).
  - Kurumsal davet token'ı → `CORPORATE_HR` / `SPEAKER` / `VIP`.
  - Yönetici atamalı → `STAFF` / `ADMIN`.
- **Dil Tercihi (`TR` / `EN`):** İlk ekranda seçilir; hesap profiline kaydedilir; eğitimler, grafik etiketleri, sınav soruları, QR ekranları ve bildirimler seçili dilde çalışır (istendiğinde tek dokunuşla değiştirilir).
- **Kayıt Anı Yetkisi:** Hesap doğrulandığı saniyede **Mavi Zon Dijital QR Kartı** (`BLUE_ACTIVE`) üretilir. **Kırmızı Zon** ve **Yuvarlak Masa** ön eleme tamamlanana kadar kilitlidir.

---

### 1.2 Kaliteli, Metin + Grafik Tabanlı Çift Dilli Müfredat (`TR` & `EN`)

Yüzeysel veya göstermelik içerik yerine, bir üniversite zirvesinin akademik ve sektörel standardına yakışan **4 derinlikli okuma + interaktif grafik modülü** tasarlanır. Her modülün `TR` ve `EN` sürümleri birebir eşdeğer teknik terminolojiyle yazılır.

| Modül | Başlık (`TR` / `EN`) | İnteraktif Grafikler & Görsel Materyaller | Ölçülen Yetkinlik |
|---|---|---|---|
| **Modül 1** | **Birim Ekonomi, Finansal Okuryazarlık & Makro Görünüm** *(ERU × EFS)*<br>*Unit Economics, Financial Literacy & Macro Signals* | • İnteraktif **LTV / CAC & Churn** duyarlılık grafiği<br>• **Nakit Dönüşüm Şelalesi (Waterfall Chart)**<br>• Faiz – Sermaye Maliyeti – Yatırım Getirisi karşılaştırma matrisi | Finansal tabloları ve birim ekonomiyi sayılarla doğru yorumlama |
| **Modül 2** | **Sistem Mühendisliği, Veri & Yapay Zeka Karar Mimarisi**<br>*Systems Engineering, Data & AI Decision Architecture* | • **V-Model** doğrulama & izlenebilirlik akış diyagramı<br>• Dengesiz veri setinde **Precision–Recall & Confusion Matrix** grafiği<br>• Gerçek zamanlı sistemlerde **gecikme / darboğaz dağılım grafiği** | Savunma, yazılım, veri ve mühendislik ekiplerinin teknik problemlerini okuma |
| **Modül 3** | **5 Dakikalık Meeting Point, STAR & Yuvarlak Masa Protokolü**<br>*5-Min Meeting Point, STAR & Roundtable Protocol* | • **300 Saniye Zaman Bloku Diyagramı** (`0–60s` konumlanma → `60–240s` somut katkı → `240–300s` net kapanış)<br>• **Zayıf vs. Ölçülebilir STAR Yanıtı** yan yana vaka tablosu<br>• 12 kişilik Yuvarlak Masa etkileşim haritası | Kısa sürede ölçülebilir proje çıktısı ve rol uyumu aktarabilme |
| **Modül 4** | **Kurumsal Etik, KVKK/GDPR, Saha Disiplini & Portfolyo Kanıtı**<br>*Corporate Ethics, Data Privacy, Field Protocol & Evidence* | • **Veri Gizliliği & Sorumlu AI** karar ağacı diyagramı<br>• Doğrulanabilir proje/portfolyo kanıt puanlama rubriği<br>• Kampüs Mavi/Kırmızı Zon & mülakat etiği kontrol şeması | Şeffaf beyan, kurumsal gizlilik bilinci ve profesyonel duruş |

#### İçerik Kalite & Okuma Kuralları
- Her modül 3–4 temiz editoryal bölümden oluşur; mobilde (`Flutter`) native grafikler (`fl_chart` / vektör SVG), webde interaktif SVG grafikler render edilir.
- Her bölümde grafik üzerindeki kritik veri noktalarına tıklayarak inceleme / okuma ilerlemesi izlenir; sunucu tarafı minimum okuma süresi doğrulamasıyla 3 saniyede atlama engellenir.

---

### 1.3 Sınav, Anti-Cheat ve `>= %80` Kırmızı Zon Akreditasyonu

- **Modül Sonu Kontrolleri:** Her modül sonunda doğrudan o modülün **grafiklerine ve vaka metnine dayalı** 3–4 soru (TR veya EN). Modül geçilmeden sonraki modül açılmaz.
- **Zamanlı Final Değerlendirmesi:**
  - 4 modül bittiğinde açılır; en az **60+ soruluk çift dilli (TR/EN) bankadan** aday bazlı **rastgele 15 soru** çekilir (şık sıraları karıştırılmış).
  - **Süre:** 15 dakika (sunucu tarafı `exam_started_at` + `exam_deadline_at` ile takip; istemci saati değiştirilse bile manipüle edilemez).
  - **Geçme Barajı:** **>= %80 (en az 12/15 doğru)**.
  - **Güvenlik:** Doğru cevaplar **asla** mobil uygulamaya veya tarayıcıya gönderilmez; puanlama tamamen TEDÜ sunucusundaki API'de yapılır.
  - **Soğuma & Hak:** Baraj altı kalan aday için 6–24 saat soğuma süresi (yapılandırılabilir) ve toplam en fazla 3 deneme hakkı.
- **Portfolyo / Somut Birikim Beyanı:**
  - Otomatik sunucu doğrulaması (anlamlı metin kontrolü, ölçülebilir metrik, erişilebilir HTTPS GitHub/LinkedIn/Portfolyo formatı) → 50.000 kullanıcıda insan darboğazı yaratmadan anında puanlanır.
- **Sertifika & Kırmızı Zon Geçişi:**
  - `>= %80` sınav + geçerli portfolyo tamamlandığında kullanıcı otomatik `RED_ZONE_APPROVED` olur; **Ed25519 / HMAC-SHA256 kriptografik imzalı** kişisel Kırmızı Zon QR'ı ve çift dilli indirilebilir PDF sertifikası anında aktifleşir.

```mermaid
flowchart LR
    A["Sign-Up (Herkese Açık · TR/EN)"] --> B["E-Posta OTP & Profil"]
    B --> C["Mavi Zon QR Aktif"]
    C --> D["4 Modül: Metin + İnteraktif Grafik (TR/EN)"]
    D --> E["Modül Grafik/Vaka Soruları"]
    E --> F["Sunucu Puanlı Final Sınavı (15 Soru / 15 Dk)"]
    F -->|"< %80"| G["Soğuma Süresi & Yeniden Deneme"]
    F -->|">= %80"| H["Otomatik Portfolyo / Kanıt Doğrulama"]
    H --> I["İmzalı Kırmızı Zon QR + Çift Dilli PDF Sertifika"]
```

---

## 2. QR Mimarisi, 4'lü Bağımsız Masa QR'ları ve Saha Operasyonu

### 2.1 Masalarda 4'er Bağımsız QR Kurgusu (Görevliden Bağımsız)

Büyük yuvarlak masalarda ve Meeting Point masalarında tek bir QR kartı önünde kuyruk oluşmasını ve her masa başına görevli gereksinimini tamamen ortadan kaldırmak için **her masanın 4 kenarında/köşesinde 4 adet fiziksel QR** yer alır:

- **Çok Amaçlı Salon Yuvarlak Masaları (`RT-01`, `RT-02`, `RT-03`, `RT-04`):**
  - Her yuvarlak masada 4 ayrı konumda baskılı akrilik/masa çadırı QR etiketi bulunur: `SM27:RT:01:Q1` .. `SM27:RT:01:Q4` (aynı masaya bağlı 4 bağımsız tarama noktası).
  - Katılımcı masaya oturduğunda telefonundan (Flutter App veya Web PWA) önündeki QR'ı **görevliye ihtiyaç duymadan** okutur:
    - **Onaylı Slotu Varsa:** Ekranda büyük animasyonlu **YEŞİL ONAY KARTI** (Ad Soyad, Masa No, Saat, Oturum Başlığı) açılır; moderatörün ekranındaki canlı oturma listesinde katılımcı anında "MASADA" olarak işaretlenir.
    - **Yedek Listede & `T-5 Dk` Boş Koltuk Varsa:** Sistem boşalan koltuğu otomatik o katılımcıya atar ve check-in yapar.
    - **Yetkisiz / Farklı Masa İse:** Ekranda net bilgi kartı (hangi masaya/saate kayıtlı olduğu veya Kırmızı Zon/başvuru şartı) gösterilir.
- **Fuaye Meeting Point Masaları (`MP-01` .. `MP-24`):**
  - Her masada **4'lü (veya 4 köşe) baskılı QR etiketi** (`SM27:MP:07:Q1..Q4`).
  - Eşleşen iki kişi masaya gelip kendi önündeki QR'ı okuttuğunda sunucu iki taramayı eşleştirir → **5 dakikalık (MP-01..16) veya 15 dakikalık (MP-17..24) geri sayım sayacı her iki telefonda senkron başlar!**
  - Randevu saatinden itibaren 2 dakika içinde tarama yapılmazsa (no-show), masa otomatik boşa düşer ve bekleyen eşleşmeye tahsis edilir.

### 2.2 Tüm QR Türleri Özeti

| QR Türü | Fiziksel Adet | Kim Okutur? | Görevli Gerekir mi? | Sunucu / Uygulama Aksiyonu |
|---|---|---|---|---|
| **Katılımcı Dönen QR Kartı** | Her kullanıcıya 1 dinamik QR (`90 sn` TOTP/HMAC yenileme + offline yedek) | Kapı görevlisi veya Şirket İK | Kapı & Kırmızı Zon girişinde | Yetki doğrulama (`MAVİ / KIRMIZI / VIP`), anti-passback kontrolü, İK lead kaydı. |
| **Giriş Kapıları (`GATE-1..3`)** | 3 ana kapı (her kapıda 2–4 hızlı tarama noktası + büyük self-checkin panosu opsiyonu) | Görevli (veya hızlı turnike/tablet) | Giriş akreditasyonunda | Kampüs girişi, anlık toplam katılımcı sayacı, bileklik eşleştirme. |
| **Konferans Salonları** | 4 ana salon (`Ahmet Ersan`, `D Blok`, `A/B ERU×EFS`, `Teacher+`) — kapı başı 4 büyük poster QR | Katılımcı (Self-Check-in) | **Hayır** | Oturum yoklaması + **Canlı Q&A & Anket** ekranının otomatik açılması + Sektörel Pasaport puanı. |
| **Yuvarlak Masalar (`RT-01..04`)** | **Masa başı 4 QR** (`4 × 4 = 16` fiziksel QR) | Katılımcı (Self-Check-in) | **Hayır** | Slot doğrulama, moderatör canlı listesi, 5 dk kala no-show koltuğunun yedek listeye otomatik açılması. |
| **Meeting Point (`MP-01..24`)** | **Masa başı 4 QR** (`24 × 4 = 96` fiziksel QR) | Eşleşen 2 katılımcı | **Hayır** | Çift taraflı doğrulama ile **5 dk / 15 dk kronometre** otomatik başlar; no-show iptali. |
| **Kurumsal Stantlar (`ST-01..60`)** | 50–60 stant (her stantta 2–4 köşe QR + İK cihazı) | Çift yönlü (Öğrenci ↔ İK) | **Hayır** | Öğrenci okutursa: şirket açık pozisyonları + tek tıkla KVKK onaylı CV paylaşımı + Sektörel Pasaport damgası.<br>İK okutursa: aday değerlendirme & not kartı. |
| **Özel Odak Noktaları** | Alt Geçit Tüneli, Canlı Yayın/YouTube Cebi, Ziya Gökalp Sosyal Alanı | Katılımcı | **Hayır** | Kampüs Keşif Pasaportu özel damgaları + RadioTEDU canlı yayın akışı. |

### 2.3 Senaryo A ↔ Senaryo B Canlı Geçiş Anahtarı

- Admin panelindeki tek anahtarla **Senaryo A (İncesu Çim Alan Çadırı)** ↔ **Senaryo B (Hava Muhalefeti · E Blok Spor Salonu & DB Koridor)** arasında anlık geçiş yapılır.
- **QR kodları değişmez:** `ST-01..60` fiziksel kodları sabit kalır; sunucu Redis üzerinden stantların harita koordinatlarını ve bina tarifini anında günceller; Web, `/dashboard/` ve Flutter App 3 saniye içinde yeni yerleşime geçer + push/banner bilgilendirmesi gönderir.

---

## 3. Kesinleşen Platform Modülleri (19 Modül — Tamamı Kapsamda)

### 3.1 Çekirdek Zirve & Etkileşim Modülleri (7 Modül)
1. **Kurumsal İK Lead & Aday Değerlendirme Paneli (Web + Flutter İK Modu):** Öğrenci QR tarama → anında profil (Fakülte, Sınıf, AGNO, Kırmızı Zon puanı, proje, CV linki), `1–5★` derecelendirme, hızlı etiketler (`Yaz Stajı`, `Aday Müh.`, `MT`, `Güçlü Aday`), mülakat notu, çevrimdışı yerel kuyruk ve tek tıkla KVKK onaylı **Excel (`.xlsx`) / CSV** dışa aktarım.
2. **Salon QR Bağlantılı Canlı Soru-Cevap (Q&A) & Oturum Anketi:** Salon QR'ı okutulduğunda aktif oturumun Q&A odası açılır; katılımcılar soru sorar ve beğenir (**upvote**), moderatör ekranından onaylı sorular seçilir (ERU × EFS, Ana Sahne, Teacher+).
3. **6 Sektörel Zon Keşif Pasaportu (Gamification):** 6 renk kodlu sektörel alandan en az 4 farklı stant QR'ı + 1 oturum QR'ı + 1 Özel Odak (Alt Geçit / YouTube Cebi) QR'ı toplayan katılımcı **SummitTED Explorer** rozeti kazanır (tüm stantlara dengeli trafik dağılımı).
4. **Gerçek Veriye Dayalı Canlı Yoğunluk & Yönlendirme Ekranı (`/dashboard/`):** Tüm kapı, salon, stant ve MP masası QR taramalarından Redis ile milisaniyede hesaplanan gerçek doluluk yüzdeleri ve bekleme tahminleri.
5. **Yuvarlak Masa & Meeting Point Akıllı No-Show & Yedek Liste (Waitlist):** Oturuma 5 dk kala (Yuvarlak Masa) veya 2 dk içinde (MP) check-in yapılmayan slotlar otomatik serbest kalır; bekleme listesindeki ilk sıradaki adaya anlık bildirim gider.
6. **Zirve Sonrası Otomatik Dijital Çıktılar & Etki Raporu:** Katılımcıya ziyaret ettiği şirketler, katıldığı oturumlar ve doğrulanabilir PDF sertifika özeti; TEDÜ yönetimine & sponsorlara toplam benzersiz check-in, saatlik yoğunluk, fakülte/üniversite dağılımı ve stant bazlı anonim etkileşim raporu.
7. **CV & Portfolyo Kliniği Randevu Slotu:** *Education & Global Careers* alanında Kariyer Merkezi uzmanları ve mezun mentorlarla 10 dakikalık ön rezervasyonlu CV & portfolyo inceleme slotları.

### 3.2 Katılımcı Deneyimi & Kariyer Değeri Modülleri (4 Modül)
8. **Kişisel Zirve Rotası & Çakışma Uyarıcısı:** Kullanıcının seçtiği 3 hedef sektör + onaylı Yuvarlak Masa / MP saatlerine göre otomatik 2 günlük kişisel rota; çakışan oturum/randevu uyarısı ve başlamadan **15 dk önce push bildirim** + harita yönlendirmesi.
9. **Dijital İş & Staj Panosu (Tek Tık Başvuru):** 50–60 şirketin açık staj, MT ve yeni mezun ilanları tek listede (Mavi/Kırmızı Zon, sektör ve sınıf filtreli); öğrenci kayıtlı profil + CV bağlantısıyla tek dokunuşla başvurur, başvuru doğrudan o şirketin **Davetli Şirket Paneli**'ne düşer.
10. **Katılımcılar Arası QR Kartvizit (Peer Networking):** Öğrenci, mezun ve girişimciler birbirinin QR'ını okutarak anında *"Bağlantılarım"* listesine kaydeder (LinkedIn, bölüm, ortak ilgi alanı ve kısa tanışma notu).
11. **Engelsiz Kampüs & İhtiyaç Noktaları Haritası:** İncesu ↔ Aksu arasında rampa, asansör, Alt Geçit erişimi, engelli WC, mescit, sağlık/ilk yardım, vestiyer ve ücretsiz su/şarj istasyonlarının 2D/3D haritada tek tıkla filtrelenmesi.

### 3.3 Saha Operasyonu, Lojistik & Kriz Yönetimi Modülleri (4 Modül)
12. **Stant Teknik Destek Bileti (Davetli Şirket → Görevli):** Şirket standında elektrik, Wi-Fi, masa/sandalye, su veya ses sorunu olduğunda tek tıkla bilet açılır → stant numarasıyla (`ST-14`) doğrudan o bölgedeki en yakın görevlinin ekranına görev olarak düşer.
13. **Kapı Yük Dengeleme Yönlendirmesi:** Gate-1 (Ziya Gökalp) yoğunlaştığında uygulamada ve `/dashboard/` ekranlarında otomatik *"Gate-2 (Kolej Metrosu) şu an 2 dk bekleme — oradan hızlı geçin"* canlı yönlendirmesi devreye girer.
14. **Saha Yardım / Acil Sağlık & Kayıp Eşya Bildirimi:** Uygulama içinden konumlu acil sağlık, kalabalık sıkışması veya kayıp kimlik/eşya bildirimi anında **Admin & Görevli Paneli**'ne düşer.
15. **QR İkram & Sponsor Kahve Kuponu (Ziya Gökalp Sosyal Alanı):** Katılımcı QR'ı ile tek kullanımlık kahve/ikram aktivasyon doğrulaması (mükerrer alımı engeller, sponsor kiosklarına net etkileşim raporu sunar).

### 3.4 Medya, Alt Geçit LED, Viral Yayılım & Zirve Sonrası Süreklilik (4 Modül)
16. **Alt Geçit LED Tüneli & Kampüs TV Ekran Modu (`/dashboard/led`):** Alt Geçit sağ/sol LED duvarları ve dijital totemler için özel yatay/dikey ekran modu (canlı eşleşme sayacı, yaklaşan oturum anonsları — ör. *"11:00 ERU × EFS başlıyor"* — ve dönüşümlü sponsor marka yüzeyleri).
17. **RadioTEDU Canlı Dinleme & YouTube Cebi Soru Kutusu:** Uygulama içinden RadioTEDU canlı yayını dinleme, YouTube Cebi röportaj akışını takip etme ve *"Sıradaki Konuğa Soru Gönder"* etkileşimi.
18. **Tek Tık LinkedIn / Instagram Paylaşım Kartı:** Kayıt olan veya Kırmızı Zon sertifikasını kazanan her katılımcıya kendi adıyla otomatik **"SummitTED 2027'deyim / Genç Lider Sertifikası Kazandım"** markalı paylaşım görseli (`1080×1350` Instagram & `1200×627` LinkedIn) üretimi.
19. **Zirve Sonrası 14 Günlük "Devam Eden Eşleşme" Penceresi:** 25 Mart akşamı sistem kapanmaz; 2 hafta boyunca şirketler Kırmızı Zon aday havuzundan ve staj başvurularından çevrimiçi mülakat daveti göndermeye, adaylar da ziyaret ettiği şirketlerle iletişimde kalmaya devam eder.

> *Not: 10 saniyelik oturum memnuniyet puanlaması kullanıcı tercihiyle kapsam dışı tutulmuştur.*

---

## 4. 40.000–50.000 Kullanıcı İçin TEDÜ On-Premise Optimize Mimari

40.000–50.000 kayıtlı kullanıcı ve zirve günü **5.000–10.000 eşzamanlı pik trafik** (sabah 09:30–10:30 giriş + aynı anda binlerce QR taraması ve canlı Q&A) altında sunucunun tıkanmaması için **hafif, yatay/dikey ölçeklenebilir, tek komutla kurulabilir Docker Compose mimarisi** planlanmıştır.

```mermaid
flowchart TB
    Users["40-50k Kullanıcı · Web PWA + Flutter Android/iOS"] --> Edge["Opsiyonel Cloudflare / TEDÜ Firewall + TLS"]
    Edge --> Nginx["Nginx Reverse Proxy (HTTP/2, Brotli, Rate Limit, Static Cache)"]
    Nginx --> Static["Statik Varlıklar (Web, 3D Modeller, Konsept Çizimleri, Videolar)"]
    Nginx --> API["Stateless API Kümesi (Go Fiber/Chi veya Node Fastify Cluster)"]
    API --> Redis["Redis 7 (OTP, Canlı Sayaçlar, Q&A Upvote, Waitlist ZSET, Cache, Pub/Sub)"]
    API --> PgB["PgBouncer Connection Pool"]
    PgB --> PG["PostgreSQL 16 (Partitioned qr_scans, UNIQUE Masa Kilitleri)"]
    Redis --> Worker["Async Worker (E-Posta OTP Kuyruğu, PDF Sertifika, Etki Raporu)"]
    Worker --> SMTP["TEDÜ SMTP / Kurumsal Mail Relay (SES / Postmark)"]
    API --> Mon["Prometheus + Grafana (Anlık CPU, RAM, p95 Gecikme, DB Pool)"]
```

### 4.1 50.000 Ölçeğinde Kritik Optimizasyon Kuralları

| Darboğaz Riski | Uygulanan Optimizasyon |
|---|---|
| **Veritabanı Bağlantı Taşması** | **PgBouncer** (`transaction pooling`) ile 5.000 eşzamanlı istek yalnızca 50–100 PostgreSQL bağlantısıyla işlenir. |
| **Giriş & Sınav Pik Trafiği** | Statik eğitim içerikleri, grafik verileri, program ve stant listesi **Redis + Nginx cache** (TTL 60 sn) üzerinden `< 5 ms` yanıt verir; PostgreSQL'e yalnızca yazma (sınav teslimi, check-in) gider. |
| **QR Tarama Fırtınası (1.000+ tarama/dk)** | `qr_scans` tablosu gün/saat bazlı optimize indeksli + append-only; canlı yoğunluk ve pasaport sayaçları **Redis atomic `INCR` / `SADD`** ile güncellenir, PostgreSQL'e toplu/hızlı yazılır. |
| **Çift Rezervasyon (Race Condition)** | Meeting Point ve Yuvarlak Masa koltuk tahsisinde `UNIQUE (table_id, slot_id)` DB kısıtı + Redis dağıtık kilit (`SET NX EX`). |
| **50.000 OTP E-Posta Gönderimi** | Senkron gönderim yerine **Redis kuyruğu (Worker)** üzerinden toplu/oran kontrollü gönderim + IP/e-posta bazlı rate-limit (spam ve SMTP bloklamasını önler). |
| **Düşük Bellekli Gerçek Zamanlı Yayın** | Canlı Q&A, kronometre, `/dashboard/` ve Senaryo A↔B bildirimleri **Redis Pub/Sub + hafif SSE / WebSocket** ile taşınır (10.000 açık bağlantıda `< 500 MB` RAM). |
| **Kampüs Wi-Fi / 4G Dalgalanması** | Mobil uygulama eğitim içeriklerini, kişisel imzalı QR'ı ve haritayı **yerel önbellekte (offline-first)** saklar; taramalar bağlantı gelince otomatik senkronize olur. |

### 4.2 TEDÜ Sunucu Donanım Önerisi (Ön Gereksinim)

| Senaryo | Önerilen Sunucu Kaynağı | Kapasite |
|---|---|---|
| **Tek Güçlü VM (Minimum Önerilen)** | 8–16 vCPU, 32 GB RAM, 200 GB NVMe SSD, Ubuntu 24.04 LTS, 1 Gbps hat | 50.000 kayıtlı kullanıcı, ~8.000 eşzamanlı aktif kullanıcı (`p95 < 80 ms`) |
| **2 Sunuculu Yüksek Erişilebilirlik (İdeal)** | VM-1 (App/Nginx/Redis: 8 vCPU, 16 GB RAM) + VM-2 (PostgreSQL + Yedek: 8 vCPU, 32 GB RAM, NVMe) | Sıfır tekil darboğaz, anlık otomatik yedekleme (`pg_dump` / WAL) |

### 4.3 Sıfır Kesinti & "Öğlen Çökmez" Dayanıklılık Mimarisi (Zero-Downtime & Offline Kalkanı)

Etkinlik gününün en yoğun anında (özellikle **12:00–13:30** öğle arası: sabah oturumlarının dağılması, yemek/stant yoğunluğu, 4'lü masa QR taramaları ve kampüs 4G/Wi-Fi tıkanması) sistemin **tak diye kapanıp kimseyi mağdur etmemesi** için 4 katmanlı koruma mimarisi zorunlu tutulur:

#### A. Sunucu & Uygulama Düzeyinde Kesintisizlik (Zero Single Point of Failure)
- **Çoklu API Replikası (`api-1`, `api-2`, `api-3`):** Tek bir API süreci çalışmaz; en az 2–3 bağımsız replica + otomatik `healthcheck` bulunur. Biri hata verse bile Nginx milisaniyede diğer replikaya aktarır, katılımcı hata görmez.
- **Sıkı Kaynak İzolasyonu & OOM Koruması:** Her Docker container'ında kesin RAM/CPU üst sınırı vardır. Ağır işlemler (PDF sertifika, Excel lead export, etki raporu) **ayrı düşük öncelikli `worker` container'ında** çalışır; bir şirketin rapor indirmesi asla ana QR/check-in hattını yavaşlatamaz.
- **Öncelikli Trafik Şeritleri (Graceful Degradation / Load Shedding):** Beklenmedik pik trafikte sistem tamamen çökmez; yalnızca ikincil görsel akışları otomatik gevşetir:
  - **P0 · Asla Kesilmez:** QR Check-in, Katılımcı Kartı, 4'lü Masa/Yuvarlak Masa Doğrulama, İK Lead Kaydı.
  - **P1 · Önbellekten (Redis/Nginx) Milisaniyede Sunulur:** Program, 3D/2D Harita, Stant Listesi, TR/EN Eğitim İçerikleri.
  - **P2 · Yoğunlukta Otomatik Yavaşlatılır:** Canlı yoğunluk grafiklerinin yenileme aralığı (`3 sn → 15 sn`), toplu rapor indirme kuyruğu.
- **Sorgu Kilit Koruması:** PostgreSQL'de `statement_timeout = 3000ms` ve `lock_timeout = 1500ms` zorunlu tutulur; takılı kalan tek bir sorgu asla veritabanını kilitleyemez.
- **Disk & Log Koruması:** Otomatik günlük log rotasyonu (`logrotate`) + %75 disk doluluğunda erken alarm; disk dolup veritabanının kapanması yapısal olarak önlenir.
- **Etkinlik Günü Kod Dondurma (Event-Day Freeze):** 24–25 Mart boyunca canlı sunucuya kod deploy edilmez; Senaryo A↔B, saat veya kontenjan değişiklikleri sunucuyu yeniden başlatmadan Redis üzerinden anlık yapılır.

#### B. Kampüs İnterneti veya Sunucu Koparsa Bile Çalışan Offline-First Saha Kalkanı
Öğlen 12:30'da kampüste baz istasyonu veya Wi-Fi tamamen çökse — hatta TEDÜ sunucusuna anlık erişilemese — bile **hiçbir katılımcı kapıda veya masada kalmaz**:
- **Katılımcı Uygulaması (Flutter + PWA Offline Bilet):** Giriş yapan her kullanıcının telefonunda **Ed25519 kriptografik imzalı** kimlik, Mavi/Kırmızı Zon yetkisi, onaylı Yuvarlak Masa / Meeting Point saatleri, 2 günlük program ve 2D kampüs haritası yerel şifreli önbellekte tutulur → **0 internetle** açılır ve okutulur.
- **4'lü Masa QR'larında Çevrimdışı Fallback:** Masa QR'ı okutulduğunda sunucuya 2.5 sn içinde ulaşılamazsa uygulama kullanıcının yerel imzalı biletini doğrulayıp ekranda **"Çevrimdışı Onaylı · Masa RT-02 (14:00)"** yeşil kartını açar, 5/15 dk kronometreyi yerelde başlatır ve taramayı arka plan kuyruğuna kaydeder.
- **Görevli & İK Tarayıcı (Offline Public-Key Doğrulama):** Kapı görevlisi ve şirket İK cihazları sunucunun açık anahtarını (**Ed25519 Public Key**) cihazda taşır; sıfır internetle bile sahte vs. gerçek Kırmızı Zon QR'ını ayırt eder, İK notlarını yerel SQLite kuyruğuna yazar ve bağlantı dönünce tek veri kaybı olmadan senkronize eder.

#### C. Sıcak Yedek (Warm-Standby) & Anlık İzleme
- **Canlı Sağlık Paneli & Otomatik Alarm:** Prometheus + Grafana + Alertmanager ile CPU > %75, RAM > %80, PgBouncer kuyruğu > 20 veya `5xx` oranı > %0.5 olduğunda teknik nöbet ekibine anında bildirim düşer.
- **15 Dakikalık WAL Yedek + Acil Yedek Sunucu (Failover):** Veritabanı her 15 dakikada yedeklenir; ana VM'de donanım arızası olursa önceden hazır sıcak yedek (warm-standby) VM veya bulut yedek düğümü DNS/proxy üzerinden dakikalar içinde devreye alınır.

---

## 5. Üç Özel Operasyon Paneli (Admin, Görevli ve Davetli Şirket)

Zirvenin tüm saha yönetimi karmaşadan uzak, net yetki sınırlarına sahip **3 operasyon paneli** (Web + Flutter Mobil App içinde rol bazlı tek uygulama) üzerinden yürütülür:

### 5.1 Admin Paneli (`/admin/` + Mobil Admin Modu — En Az 10+ Yetkili Hesap)

**Kariyer Merkezi ekibi, Davut Can Aslan, zirve koordinatörleri ve teknik nöbet ekibi** dahil en az **10+ bireysel yetkili hesap** (2FA/OTP korumalı) aynı anda çakışmadan çalışabilir.

| Yetenek | Operasyonel Kapsam |
|---|---|
| **Çoklu Admin & Denetim İzi (Audit Log)** | 10+ ayrı yönetici hesabı (`SUPER_ADMIN` / `OPS_ADMIN`), eşzamanlı düzenleme çakışma koruması (*optimistic locking*) ve her işlemin (`kim, ne zaman, hangi masa/katılımcı`) kaydı. |
| **Tam Katılımcı & Eğitim Görünürlüğü** | 40–50 bin katılımcı içinde anlık arama/filtreleme (Üniversite, Bölüm, Mavi/Kırmızı Zon, Sınav Puanı, Sertifika Kodu, Giriş Durumu), istisnai durumlarda manuel yetki verme veya iptal etme. |
| **Masa, Stant & Oturum Atama Motoru** | Çok Amaçlı Salon Yuvarlak Masalarına (`RT-01..04`) şirket/moderatör ve aday atama, `MP-01..24` masa tahsis/kaydırma, `ST-01..60` kurumsal stantlarını 6 sektörel zon ve Senaryo A/B konumlarına yerleştirme. |
| **Canlı Saha Komuta & Senaryo A↔B Anahtarı** | Kapı, salon, Yuvarlak Masa ve stant yoğunluklarını canlı izleme; kapı yük dengeleme eşikleri; tek tıkla **Senaryo A ↔ Senaryo B** geçişi; acil sağlık/kayıp eşya ve stant destek biletlerini yönetme; hedefli anlık duyuru (`Push + Banner`). |
| **Q&A, Alt Geçit LED, Kupon, QR Kiti & Etki Raporu** | Salon Canlı Q&A & YouTube Cebi soru onayı, Alt Geçit LED ekran (`/dashboard/led`) içerik akışı, Ziya Gökalp QR ikram/kahve kupon yönetimi, baskıya hazır PDF QR kiti ve zirve sonrası Etki Raporu (`.xlsx` / PDF). |

---

### 5.2 Görevli Paneli (`/staff/` + Mobil Görevli Modu — Sahadaki Görevliler)

Kapılar, Kırmızı Zon fuayesi, salon girişleri ve yönlendirme noktalarındaki saha görevlileri için **kalabalıkta 1 saniyede kullanılabilen** sade operasyon ekranı:

- **Hızlı & Offline QR Doğrulayıcı:** Kamera açıldığında 0.3 saniyede tarar; tam ekran **YEŞİL (`GEÇİŞ ONAYLI` + ad/zon/masa)** veya **KIRMIZI (`YETKİ YOK / ÇİFT GİRİŞ / FARKLI SAAT`)** + ses/titreşim verir. İnternet koparsa cihazdaki **Ed25519 Public Key** ile çevrimdışı doğrulamaya devam eder.
- **Manuel İsim / Kod Doğrulama (Yedek):** Telefonunun şarjı biten katılımcı için ad-soyad veya kodla anlık yetki/masa kontrolü *(KVKK gereği yalnızca doğrulama gösterir, toplu liste indirilemez)*.
- **Görev Noktası, Stant Destek & Acil Yardım:** Görevli noktasını seçer (`Gate-1..3`, `Kırmızı Zon`, `Spor Salonu`, `Çok Amaçlı Salon`, `Alt Geçit`); yakındaki şirketlerden gelen **Stant Teknik Destek Biletlerini** (elektrik, Wi-Fi, masa/sandalye, su) üstlenir, Ziya Gökalp kiosklarında **QR İkram/Kahve Kuponu** onaylar ve acil sağlık/kayıp eşya bildirimlerine anında müdahale eder.

---

### 5.3 Davetli Şirket Paneli (`/kurumsal/` + Mobil Kurumsal Modu — Katılımcı Şirketler)

Zirveye davetli 50–60 şirket ve İK/mühendislik temsilcilerinin gün boyunca **hiç karışıklık yaşamadan** tüm akışını yönettiği şirket özel ekranı:

- **"Saat Kaçta Hangi Masadayım?" Kişisel Şirket Programı:**
  - **Stant Bilgisi:** Stant numarası (`ST-XX`), sektörel renk zonu, hem **Senaryo A** hem **Senaryo B** konumu ve tek tıkla kampüs haritasında gösterim.
  - **Yuvarlak Masa Takvimi:** Çok Amaçlı Salon'da şirketin moderatör/konuk olduğu saatler (`ör. 24 Mart 14:00–15:30 · Masa 02`), masaya atanan 12 adayın ön profilleri ve 4'lü QR üzerinden masaya oturanların canlı takibi.
  - **1:1 Meeting Point (`MP-01..24`) Yönetimi:** Öğrencilerden gelen 5/15 dk görüşme isteklerini onaylama/reddetme/saat önerme ve atanan masa numarasını 15 dk önceden bildirimle alma.
  - **Sahne & Medya Hatırlatıcı:** Varsa konuşma, panel veya RadioTEDU Canlı Yayın / YouTube Cebi röportaj saati.
- **Stant QR Aday Değerlendirme & KVKK Onaylı Export:**
  - Öğrenci QR'ını okutarak profil/Kırmızı Zon puanı/CV görme, `1–5★` + etiket (`Staj`, `MT`, `Aday Müh.`) + mülakat notu ekleme (çevrimdışı kuyruk destekli).
  - Yalnızca kendi standı/masasıyla etkileşen onaylı adayların **Excel (`.xlsx`) / CSV** listesini tek tıkla indirme *(diğer şirketlerden %100 veri izolasyonu)*.
- **Dijital İş/Staj İlanları & 14 Günlük Devam Eden Eşleşme:** Şirket açık staj/MT/yeni mezun ilanlarını yayınlar, tek tıkla başvuran adayları kendi panelinde filtreler ve zirve sonrası **14 gün boyunca** Kırmızı Zon havuzundan çevrimiçi mülakat daveti göndermeye devam eder.
- **Tek Tık Stant Teknik Destek Bileti:** Elektrik, Wi-Fi, masa/sandalye, su veya ses ihtiyacı olduğunda stant numarasıyla (`ST-XX`) en yakın görevliye anında destek çağrısı açar.
- **Şirket Ekibi & Gate-3 VIP Kartı:** Aynı kurumdan gelen tüm temsilcilerin Gate-3 VIP protokol QR kartlarını ve ortak aday not havuzunu tek kurum çatısında yönetme.

---

## 6. Mobil Uygulama (Flutter) %100 Özellik Eşitliği

Tek bir **Flutter (Android & iOS)** uygulaması, giriş yapan kullanıcının rolüne göre ilgili paneli açar ve webdeki **tüm özellikleri eksiksiz** barındırır:

| Modül | Katılımcı | Davetli Şirket | Görevli | Admin (10+ Kişi) |
|---|:---:|:---:|:---:|:---:|
| **Sign-Up / Login / OTP & TR-EN Dil** | Tam | Tam | Tam | 2FA / OTP |
| **4 Modül Metin + Native Grafik Eğitim & `>= %80` Sınav** | Tam | — | — | İçerik & İstatistik |
| **Dönen İmzalı Dijital QR Kartı (Offline Destekli)** | Mavi/Kırmızı | Gate-3 VIP | Görevli | Tam Yetki |
| **Native Kamera QR Tarayıcı (4'lü Masa, Salon, Stant, Kapı)** | Tam | Aday Tarama | Kapı/Zon | Tüm QR'lar |
| **3D / 2D Kampüs Planı + Canlı Senaryo A↔B** | Görüntüleme | Stant/Masa Konumu | Görev Noktası | Canlı Geçiş Kontrolü |
| **"Saat Kaçta Hangi Masa?" Takvimi, MP & Yuvarlak Masa** | Kişisel Takvim | Şirket Masa Akışı | Masa Kontrol | Atama & Düzenleme |
| **Salon Canlı Q&A, 6 Sektörel Pasaport & CV Kliniği** | Tam | — | — | Moderasyon |
| **Aday Puanlama (1–5★), Not & KVKK Excel/CSV Export** | — | Kendi Adayları | — | Genel Etki Raporu |
| **Kişisel Rota, Çakışma Uyarı, Engelsiz Harita & 15 Dk Bildirim** | Tam | Şirket Rotası | Görev Noktası | Tüm Harita & Kapı Denge |
| **Dijital İş/Staj Panosu, Peer QR Kartvizit & Paylaşım Kartı** | Tam | İlan & Başvuru | — | İstatistik |
| **RadioTEDU Canlı Dinleme, YouTube Cebi & QR İkram Kuponu** | Tam | — | Kupon Onay | LED & Yayın Akışı |
| **Stant Destek Bileti & Acil Sağlık / Kayıp Eşya (SOS)** | SOS / Kayıp | Stant Desteği | Görev Üstlenme | Komuta Merkezi |
| **Offline Doğrulama & Kuyruklama (`Ed25519`)** | Bilet & Masa | Lead Kuyruğu | Kapı & Zon | Sağlık & Alarm |

---

## 7. Faz Bazlı Uygulama Yol Haritası (Onay Sonrası)

- **Faz 0 · TEDÜ Altyapı & Domain Hazırlığı:** TEDÜ Bilgi İşlem'den Linux VM, alan adı (`summit.tedu.edu.tr` veya `arda-akgul.com` alt alanı), TLS sertifikası ve SMTP/Mail Relay erişiminin alınması; Docker Compose + Prometheus/Grafana kurulumu.
- **Faz 1 · Çekirdek Backend & Herkese Açık Auth:** PostgreSQL şeması (`users`, `admin_audit_logs`, `modules`, `questions`, `attempts`, `passes`, `rooms`, `tables_4qr`, `stands`, `qr_scans`, `meetings`, `waitlist`, `leads`, `qa_questions`, `cv_slots`, `job_posts`, `job_applications`, `peer_connections`, `support_tickets`, `sos_reports`, `coupon_redemptions`, `led_slides`), Redis katmanı, OTP e-posta kuyruğu ve TR/EN API.
- **Faz 2 · Çift Dilli (TR/EN) Metin + Grafik Eğitim & Sınav Motoru:** 4 modülün akademik/sektörel içerik + SVG/Chart veri setleri, 60+ soruluk TR/EN soru bankası, sunucu puanlı `>= %80` sınav, otomatik portfolyo kontrolü, imzalı Kırmızı Zon PDF sertifikası ve tek tık LinkedIn/Instagram paylaşım kartı.
- **Faz 3 · 4'lü Masa QR, 3 Operasyon Paneli & 19 Modülün Saha Sistemi:** Admin Paneli (10+ yetkili, masa/stant atama, Senaryo A↔B, kapı yük dengeleme, Alt Geçit `/dashboard/led`, audit log, PDF QR kiti), Görevli Paneli (offline `ALLOW/DENY` tarayıcı, stant destek görevleri, SOS/kayıp eşya, kupon onay), Davetli Şirket Paneli (masa/saat takvimi, staj ilanları/başvurular, İK lead/Excel export, 14 günlük devam eden eşleşme), Canlı Q&A, Sektörel Pasaport, CV Kliniği, Engelsiz Harita ve RadioTEDU/YouTube Cebi akışı.
- **Faz 4 · Flutter Mobil Uygulama Tam Entegrasyonu (Android & iOS):** Mevcut `summitted_app/` uygulamasının yeni TEDÜ sunucu API'sine bağlanması, native grafikli eğitim/sınav ekranları, 4 rol modu (*Katılımcı / Davetli Şirket / Görevli / Admin*) ve offline önbellek.
- **Faz 5 · 50.000 Kullanıcı Yük Testi (`k6`), 4 Saatlik Öğlen Pik Soak Testi & Offline Kriz Provası:** 50k kayıt, 10k eşzamanlı oturum, 2.000 QR/dk tarama + aralıksız **4 saatlik bellek sızıntısı (soak) testi**, kasıtlı internet/sunucu kesintisiyle offline Ed25519 QR doğrulama tatbikatı, Senaryo A→B geçiş provası ve gerçek telefonlarla kampüs içi QR testi.

---

## 8. Başlamadan Önce Son Kontrol Listesi (TEDÜ IT & İçerik)

Bu planı onayladığınızda ilk adım olarak sadece şu 3 dış bağımlılığı netleştirerek Faz 0'a geçebiliriz:
1. **Sunucu Erişimi & Alan Adı:** TEDÜ sunucusunun işletim sistemi (Ubuntu/Debian), donanım özellikleri (CPU/RAM/SSD) ve hedef domain (`summit.tedu.edu.tr` vb.).
2. **E-Posta Gönderim Servisi:** 40–50 bin OTP doğrulama e-postası için TEDÜ SMTP kotası yeterli mi, yoksa ek mail relay (ör. AWS SES / Postmark) tanımlanacak mı?
3. **Eğitim İçerik Onayı:** 4 modülün TR/EN metin + grafik + 60+ soruluk sınav taslağını önce ayrı bir içerik dokümanı olarak hazırlayıp ERU / EFS / Kariyer Merkezi onayına sunalım mı?
