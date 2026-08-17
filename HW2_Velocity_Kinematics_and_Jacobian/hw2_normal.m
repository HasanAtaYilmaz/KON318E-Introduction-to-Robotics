%% KON318E Homework 2
% Öğrenci: Hasan Ata Yılmaz - 040240789

% Sembolik değişkenlerin (mafsal açıları) tanımlanması
syms q1 q2 q3 q4 q5 q6 q7 real

% Hata payını sıfırlamak için pi değerini sembolik tanımlıyoruz
pi_yarim = sym(pi)/2;
pi_tam = sym(pi);

% Standart DH Homojen Dönüşüm Matrisi Fonksiyonu (A)
A = @(th, d, a, al) [cos(th), -sin(th)*cos(al),  sin(th)*sin(al), a*cos(th);
                     sin(th),  cos(th)*cos(al), -cos(th)*sin(al), a*sin(th);
                     0,        sin(al),          cos(al),         d;
                     0,        0,                0,               1];

% Hat uzunlukları (metre cinsinden - d parametreleri)
d1 = 0.34; d3 = 0.40; d5 = 0.40; d7 = 0.126;

% 7 Mafsal için Matrislerin Tanımlanması 
% (Dikkat: Çizimdeki X ekseni zıtlıklarını düzeltmek için 2, 4 ve 6'ya +pi eklenmiştir)
A1 = A(q1, d1, 0, pi_yarim);
A2 = A(q2 + pi_tam, 0, 0, pi_yarim);
A3 = A(q3, d3, 0, pi_yarim);
A4 = A(q4 + pi_tam, 0, 0, pi_yarim);
A5 = A(q5, d5, 0, pi_yarim);
A6 = A(q6 + pi_tam, 0, 0, pi_yarim);
A7 = A(q7, d7, 0, 0);

% Genel Sembolik İleri Kinematik Matrisi (T7_0)
T7_0_sym = simplify(A1 * A2 * A3 * A4 * A5 * A6 * A7);
disp(T7_0_sym)

% X Y Z ifadelerini elde et
position = T7_0_sym(1:3, 4);
Jv = jacobian(position , [q1, q2, q3, q4, q5, q6, q7])

% q1=q5=q6=q7=0 atamasını yap ve q2,q3,q4 kolonlarını kullan
Jv_sub = subs(Jv(:, [2 3 4]), {q1, q5, q6, q7}, {0, 0, 0, 0});
Jv_sub = simplify(Jv_sub);
disp(Jv_sub)
% Hesaplanan matrixin determinantını alacağız
detJv_sub = det(Jv_sub);
detJv_sub_sym = simplify(detJv_sub)
