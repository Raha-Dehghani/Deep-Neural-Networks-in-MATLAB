% فرض بر اینه که signals_filtered از قبل وجود داره
num_signals = size(signals_filtered, 1);
signal_length = size(signals_filtered, 2);

% RAW EEG
features_raw = signals_filtered;  % همون سیگنال فیلتر و نرمال شده

% FFT
features_fft = abs(fft(signals_filtered, [], 2));  % تبدیل فوریه، قدر مطلق
features_fft = features_fft(:, 1:floor(signal_length/2)); % فقط نیمه اول طیف

% STFT
window_size = 128;
overlap = 120;
for i = 1:num_signals
    [~, ~, ~, P] = spectrogram(signals_filtered(i, :), window_size, overlap, window_size, Fs);
    features_stft{i} = abs(P); % ماتریس زمان-فرکانس برای هر سیگنال
end

% DWT
wavelet_name = 'db4';
for i = 1:num_signals
    [cA, cD] = dwt(signals_filtered(i, :), wavelet_name);
    features_dwt{i} = [cA, cD]; % ترکیب ضرایب تقریب و جزئیات
end

disp('استخراج ویژگی‌ها با موفقیت انجام شد.')