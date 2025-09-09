# 🎈 Mall Enhanced Customer (_Montgomery County of Maryland_)

Dataset ini merupakan versi yang diperbarui dari dataset Mall Customers yang populer, dibuat untuk menyediakan sumber daya yang lebih kaya dan realistis untuk berlatih ilmu data dan pembelajaran mesin. Dataset asli hanya berisi detail demografis dasar (usia, jenis kelamin, pendapatan) dan skor pengeluaran. Meskipun berguna untuk pengelompokan sederhana, dataset tersebut kurang memiliki variasi fitur yang diperlukan untuk analisis yang lebih mendalam.
[source dataset](https://www.kaggle.com/datasets/vikasjigupta786/customer-analytics-practice-dataset)

## 📊 Dataset Description

| Kolom                 | Tipe Data | Deskripsi                                                   |
| --------------------- | --------- | ----------------------------------------------------------- |
| `customer_id`         | int64     | ID unik tiap customer                                       |
| `gender`              | object    | Jenis kelamin (Male/Female)                                 |
| `age`                 | int64     | Umur customer                                               |
| `annual_income_k`     | int64     | Pendapatan tahunan (dalam ribuan)                           |
| `spending_score`      | int64     | Skor belanja (1–100)                                        |
| `age_group`           | object    | Kelompok umur (contoh: 18-25, 26-35, 36-50, dll.)           |
| `estimated_savings_k` | float64   | Estimasi tabungan (dalam ribuan)                            |
| `credit_score`        | int64     | Skor kredit (300–850)                                       |
| `loyalty_years`       | int64     | Lama loyalitas customer (tahun)                             |
| `preferred_category`  | object    | Kategori produk favorit (Budget, Luxury, Electronics, dll.) |

### Temukan visualisasi dan query SQL di

- SQL Query ? [SQL Scripts](Scripts)
- Power BI ? [Power BI Visualization](assets/mall_customer_report.pbix)

![asset](assets/1_customer.png)

### 🔑 KPI dan metriks yg ada di dalam dataset ini

1. Dataset ini memiliki total **200** customer yg direkap dalam parameter loyalty years
2. Rata-rata umur yg dimiliki customer pada dataset ini berada di usia **39 tahun**
3. Dengan rata-rata income **$60.56**
4. Dataset ini memiliki total income keseluruhan sebesar **$12.000**
5. Dataset ini juga berisi keterangan gender yg terbagi antara Male (laki-laki) dan female (perempuan).
   - Male: **88 Customer** 44% dari total 200 customer
   - Female: **112 Customer** 56% dari total 200 customer
6. Dataset ini juga berisi rentang umur customer (age-group)
   - rentang **18-25:** 38 Customer
   - rentang **26-35:** 60 Customer (terbanyak ke 2)
   - rentang **36-50:** 62 Customer (terbanyak ke 1)
   - rentang **50-65:** 28 Customer
   - rentang **65++ :** 12 Customer
7. Distribusi Kategori **(Electronics,Fashion,Luxury dan budget)**

### 🛠 Tools yang saya gunakan

- SQL: Saya gunakan untul melakukan data cleansing/cleaning, removing duplicate, data wrangling, standarisasi data, data validation juga untuk melakukan analysis lanjutan.
- PostgreSQL: Ini merupakan RDBMS yang ideal untuk handling dan melakukan analysis mendalam.
- Visual Studio Code dan dBeaver: ini saya gunakan sejauh ini untuk melakukan manajemen database dan menjalankan query SQL.
- PowerBI: Saya gunakan untuk membuat dashboard untuk menampilkan temuan yang saya dapatkan.
- Git/Github: ini merupakan version control dan saya gunakan untuk sharing sql scripts project data analyst yang saya lakukan.

### ⚖ Business Question

1. Mencari customer yang memiliki estimated savings (menabung) tertinggi berdasarkan kategori rekomendasi ?
2. Kategori apa yang memiliki total annual income dan average estimated savings tertinggi (Produk Segmentation) ?
3. Bagaimana distribusi spending score (pengeluaran) untuk melakukan pembelian berdasarkan preferred category ?
4. Berapa possible purchase power untuk masing-masing customer ?
5. Kategori produk mana yang punya basis customer dengan income terbesar ?

### 🚦 Hasil Analisis

Dari keseluruhan query untuk projek ini digunakan untuk investigasi aspek yang spesific dalam melakukan analisis data untuk Mall enhanced Customer dataset ini. Berikut bagaimana saya menjawab setiap pertanyaan :

### 1. Mencari customer yang memiliki estimated savings (menabung) tertinggi berdasarkan kategori rekomendasi ?

## [found query in num 4](Scripts/1_kpi_metrix.sql)

![Estimated Savings](assets/2_Estimated%20Svings.png)

#### Insight yang dapat saya berikan :

1. Kategori **Electronics** menyumbang hampir **50%** dari total estimated savings, ini jauh lebih tinggi dari kategori lain. Ini menunjukan customer merasa paling banyak _hemat_ ketika melalukan pembelian di kategori ini. Sementara itu kategori **Budget** memiliki kontribusi savings paling kecil **7%**
   - Business Solution & recommendation:
     - Program loyalitas dan promosi dapat kita tawarkan unuk kategori electronics sebagai usaha untuk mempertahankan customer karena efeks savings sudah kuat.
     - Kita dapat mendorong pertumbuhan pada kategori lain (**Fashion** & **Luxury**) dengan _bundling_, _cashback_, atau _diskon tambahan_ agar customer merasakan manfaat savings di luar kategori electronics

### 2. Kategori apa yang memiliki total annual income dan average estimated savings tertinggi (Produk Segmentation) ?

## [Found this query in num 6](Scripts/2_performance_analysis.sql)

![total income per category](assets/3_produk%20segmentation.png)

#### Insight :

1. Electronic menjadi kategori yg memiliki total annual income **($5139)** dan rata-rata savings **($50)** tertinggi menjadikan electronic menjadi segment produk yg dominan.
2. Fashion menjadi kategori yg memiliki avg savings **(49)** tertinggi kedua, namun fashion tertinggal dalam konteks annual income **($2767)** secara total
   - Business Solution & recommendation:
     - Kita dapat fokus kepada segmen produk electronic untuk mempertahankan dominasinya.
     - Dengan membuat avg savings tertinggi ke dua **($49)** membuat kategori _Fashion_ dapat di beri saran untuk di kembangkan, karena segmen produk inti berpotensi berutmbuh dan menjadi produk yang potensial di pasar.

### 3. Bagaimana segmentasi customer dan produk untuk spending score (pengeluaran) melakukan pembelian berdasarkan preferred category (kategori yg direkomendasikan) ?

## [found query here num 3](Scripts/2_performance_analysis.sql)

| Preferred Category | Avg Spending Score | Total Spending | Total Customers | Spending Distribution |
| ------------------ | ------------------ | -------------- | --------------- | --------------------- |
| **Luxury**         | 83.11              | 4,488          | 54              | Profit                |
| **Electronics**    | 39.36              | 3,070          | 78              | Profit                |
| **Fashion**        | 42.63              | 1,748          | 41              | Moderately Profit     |
| **Budget**         | 27.19              | 734            | 27              | Non-Profit            |

![customer segmentation](assets/4_customer_segmentation.png)

#### Insight :

1. Walaupun kategoi **Luxury** memiliki customer hanya sejumlah 54, dengan total spending tertinggi **($4.488)** menjadikan customer ini menghasilkan profit untuk kategori **Luxury** dengan rata-rata spending mencapai **($83.11)** untuk kategori produk **Luxury**.
   - Business Solution & recommendation:
     - Menawarkan VIP program dengan benefits ekslusif dan layanan personalized untuk tingkatkan customer retention
2. Produk **Electronics** memiliki customer base sejumlah 78 orang dan menghasilkan total spending sejumlah **($3.070)**, menunjukkan produk ini profit didorong oleh volume transaksi meski rata-rata spending score untuk customer lebih rendah **($39.36)**.
   - Business Solution & recommendation:
     - Menawarkan program bundling dan subscription untuk evaluate rata-rata nilai transaksi melalui volume customer yg cukup tinggi.
3. Kategori **Fashion** menjadi kategory moderatly profit dengan total 41 orang customer dan hanya menghasilkan total spending **($1.748)** menunjukkan potensi growth yang belum optimal walaupun memiliki rata-rata spending score **($42.63)** lebih tinggi dari produk **Electronics**.
   - Business Solution & recommendation:
     - Coba menawarkan program loyalitas dan curated subscription box guna meningkatkan frekuensi pembelian.
4. Kategori **Budget** menjadi produk yg tidak profitable karena memiliki segmentasi customer hanya sejumlah 27 customer dengan hanya total spending sebesara **($734)** dan rata-rata spending terendah **($27.19)**.
   - Business Solution:
     - Tawarkan program bundles atau referral program untuk optimalkan customer acquisition cost customer.

### 4. Berapa possible purchase power untuk masing-masing customer ?

## [found query in num 6](Scripts/1_kpi_metrix.sql)

![Purchase Power](assets/5_purchase_power.png)

#### Insight:

1. Rentang umur 36-50 memiliki kemampuan membeli produk dengan spesifik **Electronics** dengan kemampuan membeli produk tertinggi dengan dominasi customer female (perempuan) **($3.194)** dibandingkan dengan male (laki-laki) hanya sejumlah **($2.189)**.
   - Rekomendasi: Menawarkan bundling untuk produk elektronik (misal gadget+aksesoris) dan mengevaluasi kampanye produk berbasis kebutuhan rumah tangga seperti (smart home) dan karena female lebih dominan maka kita bisa fokuskan pada produk yg ease of use dan time savings features
2. Rentang umur 26-35 memiliki kemampuan membeli produk, dengan spesifik produk **Luxury** dengan kemampuan membeli produk di dominasi customer female (perempuan) **($2.056)** dibandingkan dengan male(laki-laki) yang hanya sejumlah **($1.289)**.
   - Rekomendasi: Tingkatkan personalized marketing untuk luxury item dengan loyalty eksklusif atau membership, guna meningkatkan pengalaman berbelanja yang baik
3. Rentang umur 26-35 lagi-lagi memiliki kemampuan membeli produk, dengan spesifik produk **Fashion** dengan kemampuan membeli produk yg lagi-lagi di dominasi oleh female (perempuan) **($1.428)** dan male (laki-laki) hanya sejumlah **($1.354)**.
   - Rekomendasi: Manfaatkan **trend-based marketing** melalui media sosial untuk meningkatkan daya tarik fashion. Karena gap female-male tipis, dapat membuat kampanye **unisex fashion** untuk menjangkau keduanya.

### 5. Segmentasi Demografi untuk gander dan age-group byg memprioritaskan untuk menabung(savings)?

[found query in num 5](Scripts/1_kpi_metrix.sql)

---

![top savings](assets/6_savings.png)

#### Insight:

1. Rentang umur 36-50 memiliki kesadaran untuk menabung (savings) tertinggi karena lebih dari **(>71%)** dengan masing-masing dapat total savings untuk female $1.739 dan untuk male $1.221.
   - Rekomendasi: dapat diterapkan tabungan premium dan paket keluarga dengan benefit jangka panjang karena dasar untuk menabungnya sudah tinggi.
2. Untuk usia 26-35 female menjadi volume players untuk saving ratio dengan total savings untuk female sendiri sejumlah $1.264 dengan total customer yg sadar menabung 37 customer.
   - Rekomendasi: buat produk tabungan yg fleksibel seperti dengan fitur digital dan reward (cashback/poin)
3. umur 51-65 masing-masing untuk male dan female memiliki rasio savings terbaik dengan male 79.38% dan female 76.24%. Ini dapat menjadi potensi untk menawarkan produk investasi atau bahkan produk asuransi.
   - Rekomendasi: lakukan cross-selling untuk produk investasi aman dan asuransi kesehatan/pensiun untuk memaksimalkan customer yg sudah memiliki saving kuat.

# 👍 Conclusion

### 🔑 Key Insight – Conclusion

1. Electronics menjadi kategori paling dominan
   - Menyumbang income terbesar ($5.139K / 42%) dan savings tertinggi (50%).
   - Artinya segmen ini adalah backbone profit bisnis, terutama dari customer usia 36–50 female.
2. Luxury dan Fashion punya potensi pertumbuhan
   - Luxury punya spending score tertinggi (83.11) walau customer sedikit.
   - Fashion punya average savings tinggi (49) tapi total income masih tertinggal → bisa dikembangkan dengan strategi trend-based marketing & loyalty.
3. Demografi berperan penting dalam strategi produk
   - Usia 36–50 → savings & purchasing power tertinggi (produk elektronik).
   - Usia 26–35 female → volume player untuk luxury & fashion.
   - Usia 51–65 → rasio savings terbaik → cocok ditawari produk investasi & asuransi.

# 💻 Teknikal Tools and details

- Database: PostgreSQL
- Analysis tools: PostgresSQL, Dbeaver, VSCode
- Visualization: AI Tools DeepSeek, Power BI
