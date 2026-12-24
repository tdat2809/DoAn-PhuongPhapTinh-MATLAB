function [x,trace]=newtonRoot(f,df,x,tol,n)
% df=[] yêu cầu xấp xỉ đạo hàm bằng sai phân trung tâm.
assert(tol>0 && n>=1 && fix(n)==n,'Kiểm tra sai số và số lần lặp.');
trace=zeros(n,4);
fx=ppt.finiteReal(f(x));
if fx==0, trace=[0 x 0 0]; return; end
for k=1:n
    if isempty(df)
        h=eps^(1/3)*max(1,abs(x));
        slope=(f(x+h)-f(x-h))/(2*h);
    else
        slope=df(x);
    end
    ppt.finiteReal(slope);
    assert(slope~=0,'Đạo hàm bằng 0. Hãy chọn x₀ khác.');
    z=ppt.finiteReal(x-fx/slope);
    fx=ppt.finiteReal(f(z));
    trace(k,:)=[k z fx abs(z-x)];
    x=z;
    if fx==0 || (trace(k,4)<=tol && abs(fx)<=tol)
        trace=trace(1:k,:); return
    end
end
error('Newton chưa hội tụ. Kiểm tra x₀, đạo hàm hoặc giới hạn lặp.');
end
