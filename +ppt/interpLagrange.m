function [c,p]=interpLagrange(x,y)
% Khai triển hệ số cho màn hình, đánh giá trực tiếp bằng tích cơ sở.
x=x(:).'; y=y(:).'; n=numel(x);
assert(numel(unique(x))==n && n==numel(y),'Các nút x phải phân biệt và khớp với y.');
c=zeros(1,n);
for i=1:n
    rest=x([1:i-1 i+1:n]);
    c=c+y(i)*poly(rest)/prod(x(i)-rest);
end
p=@(z)sumBasis(x,y,z);
end

function v=sumBasis(x,y,z)
v=zeros(size(z));
for i=1:numel(x)
    term=y(i)*ones(size(z));
    for j=[1:i-1 i+1:numel(x)]
        term=term.*((z-x(j))/(x(i)-x(j)));
    end
    v=v+term;
end
end
