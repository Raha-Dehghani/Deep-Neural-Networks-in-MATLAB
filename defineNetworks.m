function [layers_raw, layers_fft, layers_stft, layers_dwt] = defineNetworks()
% ============ شبکه RAW EEG ============
layers_raw = [
    imageInputLayer([4097 1 1], 'Name','input','Normalization','none')
    convolution2dLayer([31 1], 16, 'Padding','same')
    batchNormalizationLayer
    reluLayer
    maxPooling2dLayer([3 1], 'Stride', [2 1])
    convolution2dLayer([3 1], 32, 'Padding','same')
    batchNormalizationLayer
    reluLayer
    globalAveragePooling2dLayer

    fullyConnectedLayer(32, 'Name', 'fc_raw')  % استخراج ویژگی
    fullyConnectedLayer(2)
    softmaxLayer
    classificationLayer
];
% ============ شبکه FFT ============
layers_fft = [
    imageInputLayer([2048 1 1], 'Name','input','Normalization','none')
    convolution2dLayer([31 1], 16, 'Padding','same')
    batchNormalizationLayer
    reluLayer
    maxPooling2dLayer([3 1], 'Stride', [2 1])
    convolution2dLayer([3 1], 32, 'Padding','same')
    batchNormalizationLayer
    reluLayer
    globalAveragePooling2dLayer

    fullyConnectedLayer(32, 'Name', 'fc_fft')
    fullyConnectedLayer(2)
    softmaxLayer
    classificationLayer
];

% ============ شبکه STFT ============
layers_stft = [
    imageInputLayer([65 57 1], 'Name','input','Normalization','none')
    convolution2dLayer(3, 16, 'Padding','same')
    batchNormalizationLayer
    reluLayer
    maxPooling2dLayer(2, 'Stride', 2)
    convolution2dLayer(3, 32, 'Padding','same')
    batchNormalizationLayer
    reluLayer
    globalAveragePooling2dLayer
    fullyConnectedLayer(32, 'Name', 'fc_stft')
    fullyConnectedLayer(2)
    softmaxLayer
    classificationLayer
];

% ============ شبکه DWT ============
layers_dwt = [
    imageInputLayer([2048 1 1], 'Name','input','Normalization','none')
    convolution2dLayer([31 1], 16, 'Padding','same')
    batchNormalizationLayer
    reluLayer
    maxPooling2dLayer([3 1], 'Stride', [2 1])
    convolution2dLayer([3 1], 32, 'Padding','same')
    batchNormalizationLayer
    reluLayer
    globalAveragePooling2dLayer
    fullyConnectedLayer(32, 'Name', 'fc_dwt')
    fullyConnectedLayer(2)
    softmaxLayer
    classificationLayer
];
disp("چهار شبکه CNN با خروجی کامل ساخته شدند.")
end