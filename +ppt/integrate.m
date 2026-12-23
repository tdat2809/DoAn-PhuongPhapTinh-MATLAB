function [I,x,y]=integrate(method,a,b,n,f,x,y)
% Với dữ liệu bảng, cận rỗng tương ứng hai đầu bảng đã sắp xếp.
if isempty(f)
    [x,idx]=sort(x(:).'); y=reshape(y(idx),1,[]);
    assert(all(diff(x)>0),'Không được trùng nút x.');
    if isempty(a), a=x(1); end
    if isempty(b), b=x(end); end
    edge=[min(a,b) max(a,b)];
    for j=1:2
        [d,k]=min(abs(x-edge(j)));
        assert(d<=32*eps(max(1,abs(edge(j)))),'Cận phải trùng một nút x trong bảng.');
        bound(j)=k; %#ok<AGROW>
    end
    keep=bound(1):bound(2);
    x=x(keep); y=y(keep);
else
    assert(n>=1 && n<=100000 && fix(n)==n,'N là số khoảng nguyên từ 1 đến 100000.');
    x=linspace(min(a,b),max(a,b),n+1);
    y=ppt.finiteReal(f(x));
end
if a==b, I=0; return; end
rules={@ppt.trapezoid,@ppt.simpson13,@ppt.simpson38};
I=ppt.finiteReal(sign(b-a)*rules{method}(x,y));
end
