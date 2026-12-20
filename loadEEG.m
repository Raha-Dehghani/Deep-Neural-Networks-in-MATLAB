% مسیر پوشه اصلی دیتاست
root = 'C:\Users\A\Desktop\folder';
% نام پنج مجموعه
groups = {'F','N','O','S','Z'};
% تعداد کل فایل‌ها
total_files = 0;
% شمارش فایل‌های هر مجموعه
for k = 1:numel(groups)
    folder = fullfile(root, groups{k});
    files = dir(fullfile(folder, '*.txt'));
    % حذف فایل‌های جانبی مک
    files = files(~startsWith({files.name}, '._'));
    fprintf('%s: %d files\n', groups{k}, numel(files));
    total_files = total_files + numel(files);
end
% ایجاد ماتریس سیگنال‌ها
signals = zeros(total_files, 4097);
% ذخیره نام مجموعه هر سیگنال
groupLabels = strings(total_files, 1);
% ذخیره نام فایل‌ها
fileNames = strings(total_files, 1);
% شمارنده
idx = 0;
% خواندن تمام فایل‌ها
for k = 1:numel(groups)
    folder = fullfile(root, groups{k});
    files = dir(fullfile(folder, '*.txt'));
    % حذف فایل‌های جانبی مک
    files = files(~startsWith({files.name}, '._'));
    for i = 1:numel(files)
        file_path = fullfile(folder, files(i).name);
        % خواندن داده متنی
        data = readmatrix(file_path);
        data = data(:)';
        % بررسی طول سیگنال
        if numel(data) ~= 4097
            error('طول فایل %s برابر 4097 نیست.', files(i).name);
        end
        % بررسی داده نامعتبر
        if any(~isfinite(data))
            error('داده نامعتبر در فایل %s وجود دارد.', files(i).name);
        end
        idx = idx + 1;
        signals(idx,:) = data;
        groupLabels(idx) = groups{k};
        fileNames(idx) = files(i).name;
    end
end
% نمایش نتیجه
fprintf('\nTotal signals loaded: %d\n', size(signals,1));
fprintf('Total labels: %d\n', numel(groupLabels));
disp('EEG files loaded successfully.');
