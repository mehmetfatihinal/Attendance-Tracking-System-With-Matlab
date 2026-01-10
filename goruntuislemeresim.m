clc; close all; clear;
csvDosyaAdi = 'YoklamaListesi.csv';
guvenEsigi = 0.85; 

[dosya, yol] = uigetfile({'*.jpg;*.png;*.jpeg;*.bmp','Resim Dosyaları'}, 'Analiz edilecek fotoğrafı seçin');
if isequal(dosya,0)
   disp('Dosya seçilmedi, program kapatılıyor.');
   return;
end
img = imread(fullfile(yol, dosya));


if ~isfile(csvDosyaAdi)
    basliklar = ["Tarih", "Saat", "Kisi", "Durum"];
    writematrix(basliklar, csvDosyaAdi);
end


disp('Model yükleniyor...');
load('DerinYoklamaModeli.mat');
myNet = yeniNet;
inputSize = myNet.Layers(1).InputSize(1:2);


faceDetector = vision.CascadeObjectDetector;
faceDetector.MergeThreshold = 5; 
bboxes = step(faceDetector, img);

if isempty(bboxes)
    disp('Resimde hiç yüz bulunamadı!');
    imshow(img);
    title('Yüz Tespit Edilemedi');
else
    disp([num2str(size(bboxes,1)), ' yüz bulundu, analiz ediliyor...']);
    

    tarih = string(datetime('now', 'Format', 'dd.MM.yyyy'));
    saat = string(datetime('now', 'Format', 'HH:mm:ss'));

    
    for i = 1:size(bboxes, 1)
        bbox = bboxes(i, :);
        
        
        x=max(1,bbox(1)); y=max(1,bbox(2)); 
        w=min(size(img,2)-x,bbox(3)); h=min(size(img,1)-y,bbox(4));
        yuzResmi = imcrop(img, [x, y, w, h]);
        yuzResmi = imresize(yuzResmi, inputSize);
        
        
        [label, scores] = classify(myNet, yuzResmi); %
        maxScore = max(scores);
        suAnkiKisi = string(label);
        
        if maxScore > guvenEsigi
            renk = 'green';
            kutuMetni = sprintf('%s (%%%.1f)', suAnkiKisi, maxScore*100);
            
            
            writematrix([tarih, saat, suAnkiKisi, "MEVCUT"], csvDosyaAdi, 'WriteMode', 'append');
            fprintf('KAYIT ALINDI: %s (Skor: %.2f)\n', suAnkiKisi, maxScore);
        else
            renk = 'red';
            kutuMetni = "Taninmiyor";
        end
        
        
        img = insertObjectAnnotation(img, 'rectangle', bbox, kutuMetni, ...
            'FontSize', 22, 'LineWidth', 4, 'Color', renk, 'TextColor', 'white');
    end
    

    figure('Name', 'Fotoğraf Analiz Sonucu');
    imshow(img);
    title([dosya, ' Analizi Tamamlandı']);
end