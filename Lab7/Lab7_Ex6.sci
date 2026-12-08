// Ngay 4/12/2026
// Nguyen Duy Khanh - 2411516
// Phan Quoc Huy - 2411250

// Ham 1: Tinh tich chap vong bang DFT (FFT/IFFT)
function y = circonv_fft(g, h)
    G = fft(g);
    H = fft(h);
    Y = G .* H;
    y = real(ifft(Y));
endfunction

// Ham 2: Tinh tich chap vong truc tiep theo dinh nghia
function y = circonv_direct(g, h)
    N = length(g);
    y = zeros(1, N);
    for n = 0:N-1
        s = 0;
        for m = 0:N-1
            // pmodulo dam bao chi so luon khong am trong [0, N-1]
            idx = pmodulo(n - m, N) + 1;
            s = s + g(m + 1) * h(idx);
        end
        y(n + 1) = s;
    end
endfunction

// Kiem chung voi du lieu cua Bai 4 va chuoi ngau nhien
g = [1, 2, 1, -1];
h = [0, 1/3, -1/3, 1/3];

y_fft = circonv_fft(g, h);
y_dir = circonv_direct(g, h);

disp("Ket qua circonv_fft:");
disp(y_fft);
disp("Ket qua circonv_direct:");
disp(y_dir);
disp("Sai so lon nhat (max |y_fft - y_dir|):");
disp(max(abs(y_fft - y_dir)));
