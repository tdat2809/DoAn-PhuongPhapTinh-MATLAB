function [d,nodes,values,w,h]=derivative(method,order,q,h,f,x,y)
% f rỗng khi nhập từ bảng, khi đó h suy ra từ lưới đều.
methods={@ppt.forward,@ppt.backward,@ppt.central};
[offset,w]=methods{method}(order);
if isempty(f)
    [x,idx]=sort(x(:).'); y=reshape(y(idx),1,[]);
    h=ppt.gridStep(x);
    [dist,i]=min(abs(x-q));
    assert(dist<=min(h/100,64*eps(max(1,abs(q)))+h*1e-10),'Điểm cần tính phải là một nút trong bảng x.');
    assert(i+min(offset)>=1 && i+max(offset)<=numel(x),'Thiếu nút lân cận. Đổi điểm tính, hướng hoặc bậc sai phân.');
    nodes=x(i+offset); values=y(i+offset);
else
    assert(h>0 && isfinite(h),'Bước h phải dương và hữu hạn.');
    nodes=q+h*offset;
    assert(numel(unique([q nodes]))==numel(unique([0 offset])),'Bước h quá nhỏ so với điểm tính.');
    values=ppt.finiteReal(f(nodes));
end
d=ppt.finiteReal(sum(w.*values)/h);
end
