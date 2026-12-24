function [a,b]=fitLine(x,y)
% Bình phương tối thiểu cho y = a + b*x, trừ trung bình để giảm sai số.
x=x(:); y=y(:);
z=x-mean(x);
assert(numel(x)==numel(y) && any(x~=x(1)) && z'*z>0,'Cần từ hai giá trị x khác nhau.');
b=(z'*(y-mean(y)))/(z'*z);
a=mean(y)-b*mean(x);
ppt.finiteReal([a b]);
end
