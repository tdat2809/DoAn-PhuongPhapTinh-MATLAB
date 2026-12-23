function [x,trace]=fixedPoint(f,g,x,tol,n)
% Cần kiểm tra cả phần dư để loại điểm bất động sai phương trình.
assert(tol>0 && n>=1 && fix(n)==n,'Kiểm tra sai số và số lần lặp.');
fx=ppt.finiteReal(f(x));
if fx==0, trace=[0 x 0 0]; return; end
trace=zeros(n,4);
for k=1:n
    z=ppt.finiteReal(g(x));
    fz=ppt.finiteReal(f(z));
    trace(k,:)=[k z fz abs(z-x)];
    x=z;
    if fz==0 || (trace(k,4)<=tol && abs(fz)<=tol)
        trace=trace(1:k,:); return
    end
end
error('Lặp chưa hội tụ. Kiểm tra g(x), điểm đầu và giới hạn lặp.');
end
