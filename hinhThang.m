function [I,w] = hinhThang(x,y)
% Một đoạn dài h đóng góp h/2 vào trọng số của mỗi đầu mút.
x=x(:).'; y=y(:).';
if numel(x)~=numel(y) || numel(x)<2 || any(diff(x)<=0)
    error('PPT:Day','Hình thang cần ít nhất hai mốc tăng và đủ giá trị y.');
end
h=diff(x);
w=([h 0]+[0 h])/2;
I=sum(w.*y);
end
