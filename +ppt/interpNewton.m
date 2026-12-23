function [c,p]=interpNewton(x,y)
% Sai phân chia tại các nút phân biệt. Dùng dạng Newton lồng để tính giá trị.
x=x(:).'; d=y(:).'; n=numel(x);
assert(numel(unique(x))==n && n==numel(d),'Các nút x phải phân biệt và khớp với y.');
for j=1:n-1
    d(j+1:n)=(d(j+1:n)-d(j:n-1))./(x(j+1:n)-x(1:n-j));
end
c=d(n);
for j=n-1:-1:1
    c=conv(c,[1 -x(j)]);
    c(end)=c(end)+d(j);
end
p=@(z)nestedValue(d,x,z);
end

function y=nestedValue(d,x,z)
y=d(end)*ones(size(z));
for i=numel(x)-1:-1:1
    y=y.*(z-x(i))+d(i);
end
end
