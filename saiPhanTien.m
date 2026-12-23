function [i,c] = saiPhanTien(bac)
if bac==1, i=[0 1]; c=[-1 1];
elseif bac==2, i=[0 1 2]; c=[-3 4 -1]/2;
else, error('PPT:Bac','Sai phân tiến hỗ trợ O(h) và O(h^2).'); end
end
