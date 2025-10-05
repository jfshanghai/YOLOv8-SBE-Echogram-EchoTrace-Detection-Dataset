% 指定文件夹路径
folder_path = 'E:\datasets\coco\paper\labels\val';

% 获取文件夹下所有 .txt 文件
files = dir(fullfile(folder_path, '*.txt'));

% 初始化总数
total_zero_count = 0;

% 遍历每个文件
for i = 1:numel(files)
    file_path = fullfile(folder_path, files(i).name);
    fid = fopen(file_path, 'r');
    if fid == -1
        fprintf('无法打开文件: %s\n', file_path);
        continue;
    end
    zero_count = 0;
    while ~feof(fid)
        line = fgetl(fid); % 读取一行
        if isempty(line)
            continue;
        end
        line_elements = strsplit(line); % 拆分行
        if strcmp(line_elements{1}, '0') % 检查第一个元素是否为 '0'
            zero_count = zero_count + 1;
        end
    end
    fclose(fid);
    fprintf('文件 %s 中以 0 开头的行数为: %d\n', files(i).name, zero_count);
    
    % 更新总数
    total_zero_count = total_zero_count + zero_count;
end

% 输出总数
fprintf('所有文件中以 0 开头的行的总数为: %d\n', total_zero_count);

%% train：0  39726
%% train：1  20051
%% train：2  4955

%% val：0    9505
%% val：1    5094
%% val：2    1210