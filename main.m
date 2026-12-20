clc; clear; close all;

disp("شروع اجرای کامل پروژه تشخیص تشنج صرعی...")

%% مرحله ۱: بارگذاری فایل‌های EEG
disp("مرحله ۱: بارگذاری داده‌ها")
loadEEG;

%% مرحله ۲: پیش‌پردازش سیگنال‌ها
disp("مرحله ۲: پیش‌پردازش سیگنال‌ها")
preprocessEEG;

%% مرحله ۳: استخراج ویژگی‌ها (Raw, FFT, STFT, DWT)
disp("مرحله ۳: استخراج ویژگی‌ها")
extractFeatures;

% ذخیره ویژگی‌های STFT و DWT برای استفاده در آموزش
save('features_stft.mat', 'features_stft');
save('features_dwt.mat', 'features_dwt');

%% مرحله ۴: تعریف برچسب‌ها (نرمال: 0، تشنجی: 1)
% فرض بر اینکه 50 سیگنال اول نرمال (Set A)، 50 تای بعد تشنجی (Set E)
disp("مرحله ۴: ساخت برچسب‌ها")
labels = [zeros(size(signals_filtered,1)/2,1); ones(size(signals_filtered,1)/2,1)];
%% مرحله ۵: آموزش مدل نهایی
disp("مرحله ۵: آموزش مدل نهایی")
trainModel(signals_filtered, labels);