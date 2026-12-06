# SummitTED 2027 — Platform, Eğitim & QR Operasyon Master Planı

> **Durum:** Taslak / Birlikte Planlama Aşaması (**Henüz uygulanmadı — onay ve kararlar sonrası faz bazlı kodlanacak**)  
> **Hedef Etkinlik:** TED Üniversitesi SummitTED Kariyer ve İnovasyon Zirvesi · **24–25 Mart 2027**  
> **Kapsam:** Web Portalı (`/summit/`, `/summit/egitim/`, `/summit/kayit/`), Katılımcı Uygulaması (`/app/` + Flutter), Kampüs Yönlendirme Ekranı (`/dashboard/`), Görevli & Kurumsal İK Panelleri ve Ortak Backend Altyapısı.

---

## 0. Planlama İlkeleri ve Mimari Hedef

Mevcut statik yapı (yerel tarayıcı `localStorage` tabanlı) tanıtım ve konsept aşaması için hazırlandı. Gerçek etkinlik gününde (**50–60 stant, 6 sektörel deneyim alanı, Mavi/Kırmızı Zon ayrımı, 2 gün Çok Amaçlı Salon Yuvarlak Masaları, 24 Meeting Point masası ve binlerce katılımcı**) sistemin güvenli, sahteciliğe kapalı ve sahada kesintisiz çalışması için aşağıdaki **3 ana eksen** planlanmıştır:

1. **Kimlik Doğrulama (Sign-Up / Login) + Metin & Grafik Tabanlı Ciddi Eğitim / Eleme Motoru**
2. **Birleşik QR Ekosistemi (Katılımcı, Kapı, Oda/Salon, Yuvarlak Masa, Meeting Point ve Stant QR'ları + Senaryo A/B Operasyonu)**
3. **Saha & Zirve Sonrası Değer Üreten Ek Modüller (İK Lead Paneli, Canlı Q&A, Sektörel Pasaport, Yedek Liste ve Etki Raporu)**

---

## 1. Giriş, Sign-Up ve Metin + Grafik Tabanlı Eğitim Sistemi

### 1.1 Hesap Oluşturma (Sign-Up) ve Rol Mimarisi

Eğitim ve akreditasyon sürecinin güvenilir olması için her kullanıcı **kayıtlı bir kimlik** ile sisteme girer. İstemci tarafında (tarayıcıda) sahte kayıt veya atlama yapılamaz.

| Rol | Kayıt / Doğrulama Yöntemi | Başlangıç Yetkisi |
|---|---|---|
| **Öğrenci / Mezun (Bireysel)** | E-posta doğrulama kodu (6 haneli OTP veya Magic Link). `@tedu.edu.tr` uzantıları otomatik "TEDÜ Öğrencisi" etiketi alır; dış üniversiteler okul/bölüm beyanı ile katılır. | Hesap açıldığında **Mavi Zon** temel profili aktif olur. **Kırmızı Zon** ve **Yuvarlak Masa** kilitlidir (`BLUE_ONLY`). |
| **Kurumsal Temsilci / İK** | Kurumsal e-posta + kurum bazlı tek kullanımlık/kota kontrollü davet token'ı. | Gate-3 VIP geçiş, kendi stant QR lead paneli ve Kırmızı Zon aday havuzu erişimi. |
| **Görevli (Kapı / Oda Operatörü)** | Admin tarafından yetkilendirilen hesaplar. | Offline destekli QR tarayıcı, kapı/oda check-in ve yetki doğrulama (`ALLOW / DENY`) ekranı. |
| **Yönetici / Zirve Komitesi** | 2 aşamalı doğrulamalı admin hesabı. | Eğitim soru bankası, Kırmızı Zon onay/iptal, Senaryo A↔B anahtarı, kontenjan ve baskı QR kiti. |

#### Onboarding (İlk Kayıt Profili)
- Ad Soyad, E-posta, Telefon, Üniversite / Fakülte / Bölüm / Sınıf, AGNO bandı
- 6 Sektörel Deneyim Alanından en fazla 3 hedef alan seçimi (*Tech & Innovation, Industry & Engineering, Brand & Retail, Mobility & Logistics, Education & Global, Business & Finance*)
- Doğrulanabilir portfolyo/CV bağlantısı (LinkedIn, GitHub veya PDF linki) ve KVKK açık rıza onayı

---

### 1.2 Metin ve Grafik Tabanlı Ciddi Eğitim Müfredatı

Göstermelik veya yüzeysel video izleme yerine, katılımcının gerçekten **okuyarak, grafik ve diyagram yorumlayarak** geçebileceği 4 ciddi modül tasarlanır:

1. **Modül 1 · Veri Okuryazarlığı, Birim Ekonomi ve Piyasa Dinamikleri *(ERU × EFS Çerçevesi)***
   - **İçerik Formatı:** Yapılandırılmış okuma metni + interaktif SVG/Chart grafikler (LTV/CAC karşılaştırma grafiği, nakit akışı / stok devir hızı şelale grafiği, faiz-yatırım karar matrisi).
   - **Odak:** Şirket iş modellerini, finansal sürdürülebilirliği ve temel makroekonomik göstergeleri doğru okuma.
2. **Modül 2 · Sistem Mühendisliği, Teknoloji ve Analitik Problem Çözme**
   - **İçerik Formatı:** Mimari blok diyagramları (V-Model doğrulama akışı, gerçek zamanlı sistem darboğazı diyagramı, dengesiz veri setinde Precision–Recall / Confusion Matrix grafiği).
   - **Odak:** Savunma, yazılım, veri bilimi ve endüstriyel üretim ekiplerinin teknik dilini anlama.
3. **Modül 3 · 5 Dakikalık Meeting Point ve Yuvarlak Masa İletişim Protokolü**
   - **İçerik Formatı:** Zaman çizelgesi grafiği (`0–60 sn` net konumlanma → `60–240 sn` ölçülebilir katkı & rol uyumu → `240–300 sn` somut sonraki adım) + "Zayıf Yanıt vs. Ölçülebilir STAR Yanıtı" karşılaştırma tabloları.
   - **Odak:** Kısa görüşmelerde genel klişeler yerine somut proje çıktılarıyla net değer sunma.
4. **Modül 4 · Kırmızı Zon Saha Disiplini, Etik, KVKK ve Somut Birikim Standardı**
   - **İçerik Formatı:** Karar ağacı diyagramları, vaka senaryoları ve kurumsal veri gizliliği kontrol listesi.
   - **Odak:** Şeffaf birikim beyanı, teknik doğrulama etiği ve profesyonel davranış standartları.

#### Okuma & İlerleme Disiplini
- Her modül 3–4 kısa okuma/grafik kartına bölünür; kullanıcı grafikler üzerindeki veri noktalarını inceleyip sonraki bölüme geçer.
- Sunucu tarafı zaman damgası (`module_started_at`) ile modülü okumadan 5 saniyede sona atlama engellenir.

---

### 1.3 Sunucu Doğrulamalı Sınav ve Eleme Kurgusu

- **Modül Sonu Mini Değerlendirme:** Her modülün sonunda o modüldeki **metin ve grafiklere doğrudan referans veren** 3–4 soru (ör. *"Yukarıdaki grafiğe göre Q3'te nakit dönüşüm süresini bozan ana etken nedir?"*). %100 veya en az 3/4 başarı gerekir.
- **Final Yeterlilik Değerlendirmesi:** 4 modül tamamlandıktan sonra açılır.
  - Soru havuzundan her aday için **rastgele seçilen** 12–15 soru (şık sırası karıştırılmış, grafik/tablo yorumlama ağırlıklı).
  - Süre sınırı (ör. 15 dakika), geçme barajı (**>= %80**).
  - **Güvenlik:** Doğru cevap anahtarı **hiçbir zaman tarayıcı JS koduna gönderilmez**; tüm puanlama sunucuda yapılır.
  - Başarısız denemede gerçek soğuma süresi (ör. 24 saat) ve maksimum deneme limiti (ör. toplam 2 veya 3 hak).
- **Portfolyo / Somut Kanıt Onayı:**
  - Otomatik metin/link kalite denetimi + isteğe bağlı komite hızlı onay kuyruğu.
- **Sonuç:** Onaylanan hesap `RED_ZONE_APPROVED` statüsüne yükselir; kullanıcıya **kriptografik imzalı Kırmızı Zon QR Geçiş Kartı** ve doğrulanabilir dijital sertifika tanımlanır.

```mermaid
flowchart LR
    A["Sign-Up & OTP Doğrulama"] --> B["Profil & Hedef Sektörler"]
    B --> C["Mavi Zon QR Aktif"]
    C --> D["4 Modül: Metin + İnteraktif Grafik"]
    D --> E["Modül Sonu Grafik/Vaka Soruları"]
    E --> F["Zamanlı Final Değerlendirmesi (Sunucu Puanlı)"]
    F -->|"Başarısız (<%80)"| G["Soğuma Süresi & Kalan Hak"]
    F -->|"Başarılı (>=%80)"| H["Somut Kanıt / Portfolyo Onayı"]
    H --> I["Kırmızı Zon İmzalı QR & Sertifika"]
```

---

## 2. QR Mimarisi, Oda / Alan QR'ları ve Saha Ayarlamaları

### 2.1 Dört Katmanlı QR Yapısı

| QR Türü | Fiziksel / Dijital Konum | Tarama Yönü | İşlev & İş Kuralı |
|---|---|---|---|
| **1. Katılımcı QR Kartı** | Uygulama içi & web akreditasyon ekranı | Görevli veya Şirket İK okutur | Kriptografik imzalı kimlik + zon yetkisi (`MAVİ`, `KIRMIZI`, `YUVARLAK MASA`, `VIP`). Ekran görüntüsü paylaşımına karşı **dönen (rotating) kısa ömürlü token** (ör. 90 sn yenileme) + offline yedek imza. |
| **2. Kapı Akreditasyon QR'ları** | `GATE-1` (Ziya Gökalp), `GATE-2` (Yeni Kısım/Metro), `GATE-3` (K Blok VIP) | Görevli katılımcıyı okutur | Kampüs giriş yoklaması, fiziksel bileklik/yaka kartı eşleştirme, canlı giriş sayacı. |
| **3. Oda, Salon & Yuvarlak Masa QR'ları** | `ROOM-AHMET-ERSAN`, `ROOM-DB-AMFI`, `ROOM-AB-ERU-EFS`, `ROOM-TEACHER-PLUS`, `ROOM-RT-01..04` (Çok Amaçlı Salon) | **Açık Salonlar:** Katılımcı kapıdaki büyük QR'ı okutur.<br>**Kontrollü Alanlar (Kırmızı Zon & Yuvarlak Masa):** Görevli katılımcıyı okutur. | Açık salonlarda self-check-in → oturum yoklaması + canlı Q&A ekranı açılır.<br>Kırmızı Zon ve Yuvarlak Masalarda görevli taraması anında **YEŞİL (GEÇİŞ ONAYLI)** veya **KIRMIZI (YETKİ YOK / FARKLI MASA)** döner. |
| **4. Stant & Meeting Point QR'ları** | 50–60 Kurumsal Stant (`ST-01..60`, 6 sektörel renk) ve `MP-01..24` Masaları | **Stant:** Çift yönlü (öğrenci stantı veya İK öğrenciyi okutur).<br>**MP Masası:** İki katılımcı masa QR'ını okutur. | Stant taramasında KVKK onaylı tek tıkla CV/profil paylaşımı + İK not alma.<br>Meeting Point masa QR'ı iki taraftan okutulduğunda **5 dk (veya 15 dk) sayaç otomatik başlar**; gelmeyen masa 2 dk sonra boşa düşer. |

### 2.2 Oda & Alan Bazlı Yetki Matrisi

| Alan / Oda | Erişim Kuralı | Kapasite & Check-in Davranışı |
|---|---|---|
| **İncesu Çim Alan Çadırı *(Senaryo A)* / E Blok Spor Salonu & DB Koridor *(Senaryo B)*** | Tüm kayıtlılar (`MAVİ` + `KIRMIZI` + `VIP`) | Stant QR taraması + genel yoğunluk takibi |
| **K Blok Kırmızı Zon Kurumsal Fuaye** | Yalnızca `RED_ZONE_APPROVED` + `VIP` | Görevli kapı taraması zorunlu; aynı QR ile 2 dk içinde çift giriş (passback) uyarısı |
| **Çok Amaçlı Salon · Yuvarlak Masa 01–04 (2 Gün)** | Yalnızca ilgili masa + saat slotuna onaylı adaylar | Görevli taraması + **5 dk kala gelmeyenin yerini yedek listeye devretme** |
| **Ahmet Ersan, D Blok Amfi, A/B Blok ERU × EFS** | Genel erişim (ERU × EFS ön sıra kodları hariç) | Salon girişindeki poster QR ile self-check-in → katılım puanı + canlı Q&A |
| **Alt Geçit Dijital Tüneli & Canlı Yayın / YouTube Cebi** | Genel erişim + medya/konuk slotları | Etkileşim/keşif QR noktası (Sektörel Pasaport damgası) |

### 2.3 Senaryo A ↔ Senaryo B Anlık Operasyon Ayarlaması

Olumsuz hava koşullarında admin panelinden tek anahtarla **Senaryo A (Açık Alan)** → **Senaryo B (Hava Muhalefeti · Spor Salonu & DB Koridor)** geçişi yapılır:
- Tüm `ST-01..60` stant kayıtlarının harita koordinatları ve bina açıklamaları anlık olarak Senaryo B lokasyonlarına döner (stant QR kodları **değişmez**, sadece arka plandaki konum haritası güncellenir — yeniden baskı gerekmez!).
- Katılımcı uygulamasına ve `/dashboard/` ekranlarına otomatik yönlendirme duyurusu düşer.

### 2.4 Offline Dayanıklılık & Fiziksel Baskı Kiti

- **Offline Kapı Tarayıcı:** Görevli cihazları kampüs interneti yavaşlasa bile imzalı QR'ın kriptografik geçerliliğini internet olmadan doğrular; tarama loglarını yerel kuyrukta tutup bağlantı geldiğinde sunucuya aktarır.
- **Otomatik Baskı QR Kiti (`/admin/qr-kit`):** Tek tıkla baskıya hazır PDF üretimi:
  - Kapı ve salon girişleri için A4 yönlendirme QR posterleri
  - `MP-01..24` ve `Yuvarlak Masa 01–04` için A6 masa üstü çadır kartları
  - 6 sektörel renk kodlu `ST-01..60` stant etiketleri

---

## 3. Başka Neler Eklenebilir? (Yüksek Değerli Öneriler)

Aşağıdaki modüllerden hangilerini kapsama alacağımıza birlikte karar verebiliriz:

1. **Kurumsal İK Lead & Aday Değerlendirme Paneli *(Öncelikli Öneri)***
   - Stant yetkilisi öğrencinin QR'ını okuttuğunda profili (bölüm, sınıf, Kırmızı Zon puanı, proje özeti, CV linki) ekrana gelir.
   - Tek dokunuşla `1–5 yıldız`, etiket (`Yaz Stajı`, `Aday Mühendis`, `MT`, `Güçlü Aday`) ve kısa mülakat notu ekler.
   - Zirve bitiminde tek tıkla KVKK onaylı **Excel / CSV** aday listesi indirir. *(Sponsorlar için en somut ölçülebilir fayda.)*
2. **Salon QR Bağlantılı Canlı Soru-Cevap (Q&A) & Oturum Anketi**
   - Salon girişindeki QR'ı okutan katılımcı konuşmacıya soru gönderir; diğer katılımcılar beğendiği soruyu yukarı taşır.
   - Moderatör tablet/ekranından onaylı soruları seçer (özellikle **ERU × EFS Ortak Oturumu** ve **Ana Sahne** panelleri için ideal).
3. **6 Sektörel Zon Keşif Pasaportu (Kampüs Trafik Dengeleyici)**
   - 6 sektörel alandan en az 4 farklı stant QR'ı + 1 oturum QR'ı + 1 Alt Geçit/Canlı Yayın QR'ı okutan katılımcılar dijital **SummitTED Explorer** rozeti kazanır (kampüs içi ikram, çekiliş veya öncelikli CV kliniği ile bağlanabilir; tüm stantlara dengeli ziyaret sağlar).
4. **Gerçek Veriye Dayalı Canlı Yoğunluk & Bekleme Ekranı (`/dashboard/`)**
   - Sahte simülasyon yerine gerçek kapı, salon ve MP masası QR taramalarından üretilen anlık doluluk oranları.
5. **Yuvarlak Masa & Meeting Point Akıllı Yedek Liste (No-Show Koruması)**
   - Onaylı katılımcı oturuma 5 dakika kala check-in yapmazsa sistem boş koltuğu otomatik olarak bekleme listesindeki sıradaki adaya bildirimle açar.
6. **Zirve Sonrası Otomatik Dijital Çıktılar & Etki Raporu**
   - **Katılımcıya:** Katıldığı oturumları, ziyaret ettiği şirketleri ve doğrulanabilir katılım belgesini içeren kişisel özet.
   - **TEDÜ Yönetimine & Sponsorlara:** Toplam benzersiz check-in, fakülte/sınıf dağılımı, saatlik yoğunluk eğrisi ve stant bazlı etkileşim raporu.
7. **CV & Portfolyo Kliniği Randevu Slotu**
   - *Education & Global Careers* alanında Kariyer Merkezi uzmanları veya mezun mentorlarla 10 dakikalık CV inceleme randevusu.

---

## 4. Teknik Altyapı Önerisi (Ölçeklenebilir & Düşük Maliyetli)

| Katman | Önerilen Çözüm | Gerekçe |
|---|---|---|
| **Backend & Veritabanı** | **Supabase** (PostgreSQL + Auth OTP + Row-Level Security + Edge Functions + Realtime) | 3.000–5.000 katılımcıyı ücretsiz/düşük maliyetli katmanda taşır; tek API hem Web (`/summit/`, `/app/`, `/dashboard/`) hem Flutter APK tarafından kullanılır. |
| **QR Güvenliği** | Sunucu taraflı **HMAC-SHA256 / Kısa JWT** + dönen zaman penceresi | Ekran görüntüsü ile yetkisiz girişi önler; görevli tarayıcıda offline doğrulamayı mümkün kılar. |
| **Frontend & Mobil** | Mevcut GitHub Pages statik arayüzleri + Flutter uygulaması (API istemcisi bağlanır) | Mevcut tasarım ve 3D/2D harita altyapısı korunur, `localStorage` yerine gerçek API senkronizasyonu gelir. |

---

## 5. Uygulama Fazları (Onay Sonrası Yol Haritası)

- **Faz 1 · Kimlik & Veri Çekirdeği:** Backend kurulumu, veritabanı şeması (`users`, `modules`, `questions`, `attempts`, `passes`, `rooms`, `stands`, `scans`, `meetings`, `leads`), Sign-Up + OTP girişi.
- **Faz 2 · Metin + Grafik Eğitim & Sınav Motoru:** 4 modülün metin + interaktif SVG/Chart içerikleri, sunucu puanlı modül/final sınavları, portfolyo onay kuyruğu ve imzalı Kırmızı Zon sertifikası.
- **Faz 3 · QR Ekosistemi & Görevli Tarayıcı:** Katılımcı dönen QR kartı, kapı/oda/Yuvarlak Masa görevli tarayıcı ekranı, `MP-01..24` kronometreli check-in, `ST-01..60` çift yönlü stant QR'ı ve Senaryo A↔B canlı anahtarı.
- **Faz 4 · Ek Modüller & Saha Provası:** Şirket İK Lead Paneli, Canlı Q&A, Sektörel Pasaport, baskıya hazır PDF QR kiti ve 50+ eşzamanlı cihaz yük testi.

---

## 6. Birlikte Netleştireceğimiz Kararlar

Kodlamaya geçmeden önce aşağıdaki 5 karar noktasını birlikte netleştirmemiz yeterli:

1. **Kayıt Kapsamı:** Sistem sadece `@tedu.edu.tr` öğrencilerine mi açık olacak, yoksa diğer üniversite öğrencileri ve mezunlar da (farklı etiketle) kayıt olabilecek mi?
2. **Eğitim & Eleme Sıkılığı:** Kırmızı Zon için otomatik sınav barajı (`>= %80`) + portfolyo kontrolü yeterli mi, yoksa her adaya komiteden manuel "Onayla" adımı da eklensin mi?
3. **Oda / Salon QR Davranışı:** Açık konferans salonlarında *katılımcının kapıdaki QR'ı okutması (self-check-in)*, Kırmızı Zon ve Yuvarlak Masalarda ise *görevlinin katılımcının QR'ını okutması* hibrit modeli uygun mu?
4. **Ek Özellik Seçimi:** Bölüm 3'teki önerilerden hangilerini **kesin kapsam** olarak alalım? (Örn: *İK Lead Paneli + Canlı Q&A + Sektörel Pasaport + No-Show Yedek Liste*)
5. **Backend Tercihi:** Ücretsiz/düşük maliyetli **Supabase** (PostgreSQL + OTP Auth) ile ilerleyelim mi, yoksa TEDÜ'nün kendi sunucusu / başka bir altyapı mı kullanılacak?
