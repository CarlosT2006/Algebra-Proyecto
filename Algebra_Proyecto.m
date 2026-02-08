clear;
clc;
close all;

% Abrir ventana para elegir imagen
[file, path] = uigetfile({'.jpg;.png;.bmp;.tif'}, 'Selecciona una imagen');

% Verificar que se eligió una imagen
if isequal(file,0)
    error('No se seleccionó ninguna imagen');
end

A = imread(fullfile(path, file));

% Convertir a escala de grises si es a color
if ndims(A) == 3
    A = rgb2gray(A);
end

A = double(A);

% SVD
[U,S,V] = svd(A);

k = 150;

% Reconstrucción
Ak = U(:,1:k) * S(1:k,1:k) * V(:,1:k)';

% Mostrar resultados
figure
subplot(1,2,1)
imshow(uint8(A))
title('Imagen original')

subplot(1,2,2)
imshow(uint8(Ak))
title(['Imagen comprimida (k = ', num2str(k), ')'])