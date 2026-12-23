function [I,B] = tichPhan(pp,a,b,nguon,thamSo)
% Hàm số: tichPhan('s13',0,pi,@sin,12). Bảng: tichPhan('trap',[],[],x,y).
if isa(nguon,'function_handle')
    n=thamSo;
    if ~isscalar(n) || ~isfinite(n) || n~=fix(n) || n<1 || n>50000
        error('PPT:N','N phải là số nguyên từ 1 đến 50000.');
    end
    if a==b, x=a;
    else, x=linspace(min(a,b),max(a,b),n+1); end
    y=pptinh.giaTri(nguon,x);
else
    x=nguon(:).'; y=thamSo(:).';
    if numel(x)~=numel(y) || numel(x)<2 || any(diff(x)<=0)
        error('PPT:Day','Cần các mốc x tăng nghiêm ngặt và đủ giá trị y.');
    end
    if isempty(a), a=x(1); end
    if isempty(b), b=x(end); end
    ia=pptinh.viTri(x,a); ib=pptinh.viTri(x,b);
    k=min(ia,ib):max(ia,ib);
    x=x(k); y=y(k);
end
if numel(x)==1, I=0; B=[0 x y 0 0]; return; end
switch pp
    case 'trap', [I,w]=pptinh.hinhThang(x,y);
    case 's13',  [I,w]=pptinh.simpson13(x,y);
    case 's38',  [I,w]=pptinh.simpson38(x,y);
    otherwise, error('PPT:PP','Sai phương pháp tích phân.');
end
if a>b, I=-I; w=-w; end
B=[(0:numel(x)-1).' x(:) y(:) w(:) w(:).*y(:)];
if ~isfinite(I), error('PPT:So','Tích phân vượt giới hạn số.'); end
end
