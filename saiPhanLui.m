function [i,c] = saiPhanLui(bac)
% Đảo chiều chỉ số của công thức tiến và đổi dấu đạo hàm bậc nhất.
[i,c]=pptinh.saiPhanTien(bac);
i=-i; c=-c;
end
