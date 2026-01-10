
clc; clear; close all;


modelDosyasi = 'DerinYoklamaModeli2.mat';
resimYolu = '/Users/fatihsmac/desktop/Attendance Tracking System/yuz_verileri/ronaldo/10.jpg'; 
excelDosyasi = 'yoklama_listesi.xlsx';
esikDegeri = 0.7; 
bugun = string(datetime('now', 'Format', 'dd-MM-yyyy'));


if ~isfile(modelDosyasi)
    error('Model bulunamadı! Lütfen önce eğitimi tamamlayın.');
end
load(modelDosyasi); 


if ~isfile(resimYolu)
    error('Belirtilen resim dosyası bulunamadı!');
end
img = imread(resimYolu);
detector = vision.CascadeObjectDetector();
bbox = step(detector, img); 

loggedToday = string([]);
if isfile(excelDosyasi)
    mevcutVeri = readtable(excelDosyasi);
    if ~isempty(mevcutVeri) && any(strcmp('Tarih', mevcutVeri.Properties.VariableNames))
        bugunkuKayitlar = mevcutVeri(string(mevcutVeri.Tarih) == bugun, :);
        loggedToday = string(bugunkuKayitlar.Isim);
    end
end


if isempty(bbox)
    disp('Resimde hiç yüz bulunamadı.');
else
    for i = 1:size(bbox, 1)
        
        face = imcrop(img, bbox(i,:));
        face = imresize(face, [224 224]); %
        
        
        [tahmin, skorlar] = classify(yeniNet, face); %
        maxSkor = max(skorlar);
        
        if maxSkor >= esikDegeri
            isim = string(tahmin);
            etiket = sprintf('%s (%%%.1f)', isim, maxSkor*100);
            renk = 'green';
            
            
            if ~any(loggedToday == isim)
                zaman = string(datetime('now', 'Format', 'HH:mm:ss'));
                yeniSatir = table(bugun, zaman, isim, 'VariableNames', {'Tarih', 'Saat', 'Isim'});
                writetable(yeniSatir, excelDosyasi, 'WriteMode', 'append');
                loggedToday = [loggedToday; isim];
                fprintf('[KAYIT] %s bulundu.\n', isim);
            end
        else
            etiket = 'Bilinmeyen';
            renk = 'red';
        end
        
        img = insertObjectAnnotation(img, 'rectangle', bbox(i,:), etiket, ...
            'FontSize', 22, 'LineWidth', 4, 'Color', renk);
    end
end


imshow(img);
title([char(resimYolu) ' - Analiz Sonucu']);