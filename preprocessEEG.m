% فرض کنیم ماتریس signals همین الان لود شده و آماده‌ست
Fs = 173.61;       % نرخ نمونه‌برداری دیتاست Bonn EEG
Fc = 40;           % فرکانس قطع فیلتر پایین‌گذر

% طراحی فیلتر پایین‌گذر با استفاده از Butterworth
[b, a] = butter(4, Fc/(Fs/2), 'low');

% تعداد سیگنال‌ها
num_signals = size(signals, 1);

% پیش‌پردازش سیگنال‌ها
signals_filtered = zeros(size(signals));

for i = 1:num_signals
    % فیلتر کردن
    filtered = filtfilt(b, a, signals(i, :));
    
    % نرمال‌سازی به بازه [-1, 1]
    normalized = 2 * (filtered - min(filtered)) / (max(filtered) - min(filtered)) - 1;
    
    % ذخیره در ماتریس جدید
    signals_filtered(i, :) = normalized;
end

disp('پیش‌پردازش تمام سیگنال‌ها با موفقیت انجام شد.')