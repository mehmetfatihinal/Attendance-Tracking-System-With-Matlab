# Attendance-Tracking-System-With-Matlab

MATLAB üzerinde yüz tespiti (`vision.CascadeObjectDetector`) ve önceden eğitilmiş derin öğrenme modeli kullanarak otomatik yoklama kaydı oluşturan sistem.

## Dosyalar

- `model.m` — Tek görüntü üzerinden yüz tespiti ve Excel/CSV yoklama kaydı
- `goruntuisleme.m`, `goruntuislemeresim.m` — Görüntü işleme betikleri
- `DerinYoklamaModeli.mat`, `DerinYoklamaModeli2.mat` — Eğitilmiş model dosyaları
- `YoklamaListesi.csv` — Örnek yoklama listesi

## Çalıştırma

1. MATLAB içinde proje klasörünü çalışma dizini olarak aç.
2. `model.m` içindeki `resimYolu` değişkenini kendi test görseline göre güncelle.
3. `model` komutunu çalıştır.
