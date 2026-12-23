function [I,w] = simpson13(x,y)
x=x(:).'; y=y(:).'; n=numel(x)-1;
if n<2 || mod(n,2)~=0 || numel(x)~=numel(y)
    error('PPT:Simpson13','Simpson 1/3 cần N chẵn và N+1 cặp điểm.');
end
h=pptinh.cachDeu(x);
w=ones(1,n+1); w(2:2:n)=4; w(3:2:n-1)=2;
w=w*(h/3);
I=sum(w.*y);
end
