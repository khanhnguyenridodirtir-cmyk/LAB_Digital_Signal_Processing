// Ngay 4/12/2026
// Nguyen Duy Khanh - 2411516
// Phan Quoc Huy - 2411250

// Ham tinh tich chap tuyen tinh bang FFT va zero-padding
function y = linconv_fft(x, h)
    L = length(x);
    M = length(h);
    N = L + M - 1;

    // Dem khong (zero-padding) cho ca hai chuoi dat do dai N
    x_pad = [x, zeros(1, N - L)];
    h_pad = [h, zeros(1, N - M)];

    // Tinh tich chap vong N-diem qua mien tan so
    Y = fft(x_pad) .* fft(h_pad);
    y = real(ifft(Y));
endfunction

// Kiem chung voi hai chuoi co do dai khac nhau
x = [1, -2, 3, 4, 0, -1]; // Do dai L = 6
h = [0.5, 1, -0.5];       // Do dai M = 3

y_fft  = linconv_fft(x, h);
y_conv = conv(x, h);

disp("Ket qua linconv_fft:");
disp(y_fft);
disp("Ket qua conv:");
disp(y_conv);
disp("Sai so lon nhat (max |y_fft - y_conv|):");
disp(max(abs(y_fft - y_conv)));
