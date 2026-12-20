function layers = buildFinalModel()

% ورودی ویژگی ترکیب‌شده (feature fusion)
inputSize = [128 1 1]; % 4 بردار طول 32

layers = [
    imageInputLayer(inputSize, 'Name','input','Normalization','none')

    fullyConnectedLayer(64, 'Name','fc1')
    reluLayer('Name','relu1')

    fullyConnectedLayer(2, 'Name','fc2') % 2 کلاس: تشنج یا نرمال
    softmaxLayer('Name','softmax')
    classificationLayer('Name','output')
];

disp('مدل نهایی ساخته شد.')

end