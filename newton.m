function [x,B] = newton(f,df,x,tol,n)
% Nếu df = [], dùng đạo hàm số. Ngược lại dùng đạo hàm người dùng nhập.
pptinh.kiemTraLap(tol,n);
fx=pptinh.giaTri(f,x);
B=zeros(0,6);
if fx==0, return; end
B=zeros(n,6);
for k=1:n
    if isempty(df)
        h=eps^(1/3)*max(1,abs(x));
        trai=f(x-h); phai=f(x+h);
        if isfinite(trai) && isfinite(phai), d=(phai-trai)/(2*h);
        elseif isfinite(phai), d=(phai-fx)/h;
        else, d=(fx-trai)/h; end
    else
        d=pptinh.giaTri(df,x);
    end
    if d==0 || ~isfinite(d) || ~isreal(d)
        error('PPT:DaoHam','Đạo hàm bằng 0 hoặc không xác định. Hãy đổi x0.');
    end
    cu=x; x=cu-fx/d;
    if ~isfinite(x), error('PPT:Lap','Bước Newton vượt giới hạn số.'); end
    fx=pptinh.giaTri(f,x); delta=abs(x-cu);
    B(k,:)=[k,cu,d,x,fx,delta];
    if fx==0 || (delta<=tol && abs(fx)<=tol)
        B=B(1:k,:); return
    end
    if x==cu, error('PPT:Lap','Bước lặp quá nhỏ. Kiểm tra đạo hàm hoặc tăng sai số.'); end
end
error('PPT:Lap','Newton chưa hội tụ sau %d bước.',n);
end
