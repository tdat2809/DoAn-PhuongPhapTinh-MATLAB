function [I,w] = simpson38(x,y)
x=x(:).'; y=y(:).'; n=numel(x)-1;
if n<3 || mod(n,3)~=0 || numel(x)~=numel(y)
    error('PPT:Simpson38','Simpson 3/8 cần N chia hết cho 3 và N+1 cặp điểm.');
end
h=pptinh.cachDeu(x);
w=3*ones(1,n+1); w(4:3:n)=2; w([1 end])=1;
w=w*(3*h/8);
I=sum(w.*y);
end
