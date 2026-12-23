function [x,B] = lapDon(f,g,x,tol,n)
% Lặp điểm bất động, đối chiếu lại với phương trình gốc.
pptinh.kiemTraLap(tol,n);
B=zeros(0,5);
if pptinh.giaTri(f,x)==0, return; end
B=zeros(n,5);
for k=1:n
    cu=x; x=pptinh.giaTri(g,cu);
    fx=pptinh.giaTri(f,x); delta=abs(x-cu);
    B(k,:)=[k,cu,x,fx,delta];
    if fx==0 || (delta<=tol && abs(fx)<=tol)
        B=B(1:k,:); return
    end
    if x==cu
        error('PPT:HamLap','Điểm bất động chưa thỏa f(x) = 0. Kiểm tra g(x) và sai số.');
    end
end
error('PPT:Lap','Lặp đơn chưa hội tụ sau %d bước. Thử đổi g(x) hoặc x0.',n);
end
