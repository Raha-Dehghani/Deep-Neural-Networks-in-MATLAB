function trainModel(signals_filtered, labels)
% ========== بخش 1: تعریف شبکه‌های CNN برای ورودی‌های مختلف ==========
[layers_raw, layers_fft, layers_stft, layers_dwt] = defineNetworks();
final_layers = buildFinalModel();

% ========== بخش 2: استخراج ویژگی‌ها از CNN ها ==========

disp('استخراج ویژگی‌ها از شبکه‌ها شروع شد...')

num_signals = size(signals_filtered, 1);
Fs = 173.61;
signal_length = size(signals_filtered, 2);

% مرحله آماده‌سازی ورودی‌ها برای هر شبکه
X_raw = reshape(signals_filtered, [signal_length, 1, 1, num_signals]);
X_fft = reshape(abs(fft(signals_filtered, [], 2)), [signal_length, 1, 1, num_signals]);
X_fft = X_fft(1:2048, :, :, :);  % فقط نیمه اول طیف

% STFT و DWT خروجی‌ها به صورت cell استخراج شده بودن
% فرض بر اینه که قبلاً features_stft و features_dwt ساخته شدن (از extractFeatures.m)

load features_stft.mat  % باید حاوی cell array به اسم features_stft باشه
load features_dwt.mat   % باید حاوی cell array به اسم features_dwt باشه

% Resize STFT به سایز 65x57
X_stft = zeros(65, 57, 1, num_signals);
for i = 1:num_signals
    x = features_stft{i};
    X_stft(:, :, 1, i) = imresize(x, [65, 57]);
end

% Resize DWT
X_dwt = zeros(2048, 1, 1, num_signals);
for i = 1:num_signals
    x = features_dwt{i};
    x = x(1:2048);  % برش برای هماهنگی
    X_dwt(:, :, 1, i) = x(:);
end

% ========== بخش 3: گرفتن ویژگی‌ها از لایه fc_* هر شبکه ==========
disp('دریافت خروجی لایه fc_* از هر شبکه...')
% فقط یک بار شبکه‌ها رو آموزش می‌دیم روی داده‌ها با داده‌های مصنوعی برچسب‌دار
Y = categorical(labels);
% تنظیمات آموزش موقت
options = trainingOptions('adam', ...
    'MaxEpochs',1, ...
    'MiniBatchSize',8, ...
    'Shuffle','every-epoch', ...
    'Verbose',false);
% آموزش سریع برای فعال‌سازی لایه‌ها
net_raw  = trainNetwork(X_raw,  Y, layers_raw, options);
net_fft  = trainNetwork(X_fft,  Y, layers_fft, options);
net_stft = trainNetwork(X_stft, Y, layers_stft, options);
net_dwt  = trainNetwork(X_dwt,  Y, layers_dwt, options);
% استخراج ویژگی‌ها
feat_raw  = activations(net_raw,  X_raw,  'fc_raw',  'OutputAs','rows');
feat_fft  = activations(net_fft,  X_fft,  'fc_fft',  'OutputAs','rows');
feat_stft = activations(net_stft, X_stft, 'fc_stft', 'OutputAs','rows');
feat_dwt  = activations(net_dwt,  X_dwt,  'fc_dwt',  'OutputAs','rows');
% ========== بخش 4: فیوژن ویژگی‌ها ==========
features_fused = [feat_raw, feat_fft, feat_stft, feat_dwt]; % سایز: N×128
X_final = reshape(features_fused', [128 1 1 num_signals]);
% ========== بخش 5: آموزش مدل نهایی ==========
disp('آموزش مدل نهایی...')
options_final = trainingOptions('adam', ...
    'MaxEpochs', 25, ...
    'MiniBatchSize', 8, ...
    'Shuffle','every-epoch', ...
    'Plots','training-progress', ...
    'Verbose', false);

final_net = trainNetwork(X_final, Y, final_layers, options_final);

% ========== بخش 6: ارزیابی عملکرد ==========

Y_pred = classify(final_net, X_final);
accuracy = sum(Y_pred == Y) / numel(Y);

disp(['دقت مدل نهایی: ' num2str(accuracy * 100, '%.2f') '%'])

confusionchart(Y, Y_pred);
title('Confusion Matrix - Final Model');

end