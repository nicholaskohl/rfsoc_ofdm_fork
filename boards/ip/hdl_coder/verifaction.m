%verification code for the sensing unit
figure
subplot(1,2,1)
valid = out.channel_est_valid.data;
data = out.channel_est.data;
valid_indx = find(valid);
t_data = data(valid_indx(1:4096));
realPart = double(((fi(uint16(t_data(:)),1,16,14))));
imagPart = double(((fi(bitshift(t_data(:), -16),1,16,14))));
%mimic how the output is done in the hardware but in the software
z_soft = reshape(complex(realPart,imagPart),64,64);
z_soft = double(ifft(double(fi(z_soft,1,16,14)),64,1,"symmetric")) / 64;
z_soft = double(fft(double(fi(z_soft,1,16,14)),64,2)) / 64;
%plot fftshift because it looks nicer
imagesc(abs(fftshift(z_soft)));
subplot(1,2,2);
%get first 4096 valid samples from hardware and plot em
valid = out.fftvalid1.data;
data = out.fftdata1.data;
valid_indx = find(valid);
t_data = data(valid_indx(1:4096));
realPart = single(typecast(uint16(t_data(:)), 'int16')) / 2^14;
imagPart = single(typecast(uint16(bitshift(t_data(:), -16)), 'int16')) / 2^14;
z_hard = single(reshape(complex(realPart,imagPart),64,64).');
imagesc(abs(fftshift(z_hard)));