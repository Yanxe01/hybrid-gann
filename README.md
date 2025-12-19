# Hybrid GANN (Genetic Algorithm - Neural Network) Optimization

Proyek implementasi algoritma hybrid untuk optimasi bobot Neural Network menggunakan Genetic Algorithm pada MATLAB.

## Deskripsi Proyek

Proyek ini merupakan implementasi Tugas Kampus yang menggunakan **Genetic Algorithm (GA)** untuk mengoptimalkan bobot **Neural Network (NN)** dalam menyelesaikan masalah regresi. Setiap mahasiswa mendapatkan satu konfigurasi GA yang berbeda untuk proses fine-tuning.

### Konfigurasi GA - 9

Konfigurasi yang digunakan dalam proyek ini:

| Parameter     | Nilai    | Keterangan                    |
| ------------- | -------- | ----------------------------- |
| **PopSize**   | 80       | Ukuran populasi               |
| **Pc**        | 0.9      | Probabilitas crossover        |
| **Pm**        | 0.03     | Probabilitas mutasi           |
| **Seleksi**   | Roulette | Metode seleksi Roulette Wheel |
| **Crossover** | Uniform  | Metode crossover uniform      |
| **Mutasi**    | Swap     | Metode mutasi swap            |
| **Generasi**  | 200      | Jumlah maksimum generasi      |

### Arsitektur Neural Network

- **Input Layer**: 5 fitur input (disesuaikan dengan dataset)
- **Hidden Layer**: 10 neuron dengan fungsi aktivasi sigmoid
- **Output Layer**: 1 neuron untuk prediksi regresi (linear activation)

## Struktur File

```
tugas-hybrid/
├── main_GANN.m              # File utama untuk menjalankan program
├── config_setup.m           # Konfigurasi GA dan NN
├── data_preparation.m       # Persiapan dan normalisasi dataset
├── evaluateFitness.m        # Evaluasi fitness (MSE)
├── forwardNN.m              # Forward propagation Neural Network
├── rouletteSelection.m      # Implementasi seleksi Roulette Wheel
├── uniformCrossover.m       # Implementasi uniform crossover
├── swapMutation.m           # Implementasi swap mutation
├── sigmoid.m                # Fungsi aktivasi sigmoid
├── visualization.m          # Visualisasi hasil optimasi
└── GANN_model.mat          # Model hasil training (output)
```

## Cara Menggunakan

### Prerequisites

- MATLAB R2016a atau versi lebih baru
- Statistics and Machine Learning Toolbox (untuk `cvpartition` dan `mapminmax`)

### Langkah-langkah Menjalankan

1. Clone atau download repository ini
2. Buka MATLAB dan navigasi ke folder `tugas-hybrid/`
3. Jalankan file utama:
   ```matlab
   main_GANN
   ```
4. Program akan:
   - Generate dataset sintetik
   - Menjalankan optimasi GA untuk 200 generasi
   - Menampilkan progress setiap 10 generasi
   - Mengevaluasi model pada data training dan testing
   - Menampilkan visualisasi hasil
   - Menyimpan model terbaik ke `GANN_model.mat`

## Alur Kerja Algoritma

### 1. Persiapan Data

- Generate dataset sintetik dengan fungsi linear + noise
- Normalisasi data ke range [0, 1]
- Split data: 80% training, 20% testing

### 2. Inisialisasi

- Buat populasi awal (80 individu) dengan bobot acak [-1, 1]
- Setiap individu merepresentasikan satu set bobot NN lengkap

### 3. Loop Genetic Algorithm (200 Generasi)

#### a. Evaluasi Fitness

- Hitung MSE (Mean Squared Error) untuk setiap individu
- Fitness rendah = performa lebih baik

#### b. Seleksi - Roulette Wheel

- Pilih individu berdasarkan probabilitas proporsional terhadap fitness
- Individu dengan fitness lebih baik memiliki peluang terpilih lebih besar

#### c. Crossover - Uniform

- Probabilitas crossover: 0.9
- Setiap gen pada offspring dipilih secara acak dari parent1 atau parent2
- Menghasilkan 2 offspring dari 2 parent

#### d. Mutasi - Swap

- Probabilitas mutasi: 0.03
- Tukar posisi dua gen secara acak dalam kromosom
- Menjaga keragaman populasi

#### e. Elitism

- Pertahankan individu terbaik ke generasi selanjutnya
- Mencegah hilangnya solusi terbaik

### 4. Evaluasi Model

- Gunakan bobot terbaik untuk prediksi
- Denormalisasi hasil prediksi
- Hitung metrik evaluasi:
  - MSE (Mean Squared Error)
  - RMSE (Root Mean Squared Error)
  - MAE (Mean Absolute Error)
  - R² (Coefficient of Determination)

### 5. Visualisasi

- Plot konvergensi GA (best & average fitness)
- Plot prediksi vs aktual (training & testing)
- Scatter plot aktual vs prediksi

## Output Program

### Console Output

```
=== HYBRID GANN OPTIMIZATION ===

Konfigurasi berhasil dibuat
GA - PopSize: 80, Pc: 0.90, Pm: 0.030, MaxGen: 200
NN - Hidden Neurons: 10

Generating dataset sintetik...
Dataset generated: 500 samples, 5 features
Target function: Linear combination with noise
Training set: 400 samples
Testing set: 100 samples

Memulai optimasi GANN...
Populasi: 80, Generasi: 200

Gen   1/200 | Best Fitness: 0.xxxxxx | Avg Fitness: 0.xxxxxx
Gen  10/200 | Best Fitness: 0.xxxxxx | Avg Fitness: 0.xxxxxx
...
Gen 200/200 | Best Fitness: 0.xxxxxx | Avg Fitness: 0.xxxxxx

Optimasi selesai!

=== EVALUASI MODEL ===
TRAINING SET:
  MSE    : x.xxxx
  RMSE   : x.xxxx
  MAE    : x.xxxx
  R²     : x.xxxx

TESTING SET:
  MSE    : x.xxxx
  RMSE   : x.xxxx
  MAE    : x.xxxx
  R²     : x.xxxx

Model tersimpan: GANN_model.mat
```

### Grafik Visualisasi

1. **Konvergensi GA**: Menampilkan best fitness dan average fitness per generasi
2. **Prediksi Training**: Perbandingan nilai aktual vs prediksi pada data training
3. **Prediksi Testing**: Perbandingan nilai aktual vs prediksi pada data testing
4. **Scatter Plot**: Korelasi aktual vs prediksi (training & testing)

## Kustomisasi

### Mengubah Fungsi Target Dataset

Edit file [data_preparation.m](data_preparation.m) dan uncomment salah satu pilihan:

```matlab
% Pilihan 1: Linear (default)
% Pilihan 2: Non-linear (sin, cos)
% Pilihan 3: Polynomial
% Pilihan 4: Friedman Function
```

### Mengubah Konfigurasi

Edit file [config_setup.m](config_setup.m):

```matlab
GA_config.PopSize = 80;      % Ukuran populasi
GA_config.Pc = 0.9;          % Probabilitas crossover
GA_config.Pm = 0.03;         % Probabilitas mutasi
GA_config.MaxGen = 200;      % Jumlah generasi
NN_config.hiddenSize = 10;   % Jumlah neuron hidden
```

## Penjelasan Fungsi-fungsi

### config_setup.m

Setup konfigurasi parameter GA dan NN.

### data_preparation.m

Generate dan persiapan dataset sintetik dengan normalisasi dan split data.

### evaluateFitness.m

Menghitung fitness (MSE) dari satu individu (set bobot NN).

### forwardNN.m

Forward propagation Neural Network 3-layer:

- Input → Hidden (sigmoid activation)
- Hidden → Output (linear activation)

### rouletteSelection.m

Implementasi seleksi Roulette Wheel Selection berdasarkan probabilitas fitness.

### uniformCrossover.m

Implementasi Uniform Crossover: setiap gen dipilih random dari salah satu parent.

### swapMutation.m

Implementasi Swap Mutation: tukar posisi dua gen secara acak.

### sigmoid.m

Fungsi aktivasi sigmoid: f(x) = 1 / (1 + e^(-x))

### visualization.m

Membuat visualisasi grafik konvergensi GA dan hasil prediksi.

## Metrik Evaluasi

### MSE (Mean Squared Error)

```
MSE = mean((y_actual - y_pred)²)
```

Rata-rata kuadrat error, sensitif terhadap outliers.

### RMSE (Root Mean Squared Error)

```
RMSE = √MSE
```

Akar MSE, dalam satuan yang sama dengan target.

### MAE (Mean Absolute Error)

```
MAE = mean(|y_actual - y_pred|)
```

Rata-rata absolute error, lebih robust terhadap outliers.

### R² (Coefficient of Determination)

```
R² = 1 - SS_res / SS_tot
```

Proporsi variansi yang dijelaskan model (0-1, lebih tinggi lebih baik).

## Hasil yang Diharapkan

Dengan konfigurasi GA-9, diharapkan:

- Konvergensi GA stabil dalam 100-150 generasi
- R² testing > 0.85 untuk fungsi linear
- RMSE testing relatif rendah
- Tidak ada overfitting signifikan (training vs testing performance)

## Troubleshooting

### Error: "Undefined function 'cvpartition'"

**Solusi**: Install Statistics and Machine Learning Toolbox

### Warning: Singular matrix

**Solusi**: Dataset mungkin tidak cocok, coba ubah fungsi target atau parameter

### Fitness tidak konvergen

**Solusi**:

- Increase `MaxGen` (200 → 500)
- Increase `PopSize` (80 → 100)
- Adjust `Pc` atau `Pm`

## Referensi

- Goldberg, D. E. (1989). Genetic Algorithms in Search, Optimization, and Machine Learning
- Mitchell, M. (1998). An Introduction to Genetic Algorithms
- Haykin, S. (2009). Neural Networks and Learning Machines

---

**Dibuat dengan**: MATLAB R2023b
**Tanggal**: 2025
**Konfigurasi**: GA-9 (PopSize: 80, Pc: 0.9, Pm: 0.03, Seleksi: Roulette, Crossover: Uniform, Mutasi: Swap)
