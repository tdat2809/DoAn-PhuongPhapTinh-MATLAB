function I=trapezoid(x,y)
% Mỗi hình thang có thể có chiều rộng khác nhau.
x=x(:).'; y=y(:).';
assert(numel(x)>=2 && numel(x)==numel(y) && all(diff(x)>0),'Hãy nhập các nút tăng dần và đủ cặp x, y.');
I=sum(diff(x).*(y(1:end-1)+y(2:end))/2);
end
