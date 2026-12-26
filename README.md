# Attendance-Tracking-System-With-Matlab

Automated attendance tracking system in MATLAB using face detection (`vision.CascadeObjectDetector`) and a pre-trained deep learning model.

## Files

- `model.m` — Single-image face detection and Excel/CSV attendance logging
- `goruntuisleme.m`, `goruntuislemeresim.m` — Image processing scripts
- `DerinYoklamaModeli.mat`, `DerinYoklamaModeli2.mat` — Trained deep learning model files
- `YoklamaListesi.csv` — Sample attendance roster

## Running

1. Open the project folder as the current working directory in MATLAB.
2. Update the `resimYolu` variable in `model.m` to point to your test image.
3. Run the `model` command.
