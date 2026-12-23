function [i,c] = saiPhanTrungTam(bac)
if bac==2, i=[-1 1]; c=[-1 1]/2;
elseif bac==4, i=[-2 -1 1 2]; c=[1 -8 8 -1]/12;
else, error('PPT:Bac','Sai phân trung tâm hỗ trợ O(h^2) và O(h^4).'); end
end
