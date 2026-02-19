
% Instrucciones
% Elegir un archivo cualquiera y analizar su contenido en bits en forma secuencial (del 1o al último) como si hubiese sido emitido por una fuente de información de alfabeto binario.
% A partir de la secuencia muestra, estimar:
% Las probabilidades de cada símbolo del alfabeto.
% La entropía de la fuente en bits.
% El contenido de información del mensaje (archivo).
close all
clear all

%obtenemos el archivo que se va a analizar
[y, fs] = audioread('101-CarminaBurana.wav');
[N,canales] = size(y);
    Ts= 1/fs ;
    t = (0:(N-1))*Ts;
plot(t,y,'m')
xlabel('tiempo');
ylabel('magnitud');
title('archivo mensaje');
info = audioinfo('101-CarminaBurana.wav');
%disp(info);

binario = dec2bin(y);

%obteniendo la cantidad de ceros y unos
ceros = 0;
unos = 0;
for i=1:N
    for c=1:8
       if binario(i,c)=='0';
           ceros = ceros + 1;
       else
           unos = unos + 1;
       end 
    end
end

%obteniendo la probabilidad
p_unos = unos/(unos+ceros);
p_ceros = ceros/(unos+ceros);

info_prom = -p_unos*log2(p_unos)-p_ceros*log2(p_ceros);
entropiaa = info_prom*2;

fprintf('probabilidad de 0: %d\n',p_ceros);
fprintf('probabilidad de 1: %d\n',p_unos);
fprintf('entropia: %d bits\n',entropiaa);

