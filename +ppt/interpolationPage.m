function [result,info,data,cols]=interpolationPage(app,ax,m)
[x,y]=ppt.pairs(app.IX.Value,app.IY.Value);
assert(numel(x)<=20,'Tối đa 20 nút để hạn chế sai số khi khai triển.');
q=ppt.number(app.IQ.Value);
methods={@ppt.interpNewton,@ppt.interpLagrange};
[c,f]=methods{m}(x,y);
v=ppt.finiteReal(f(q)); pred=ppt.finiteReal(f(x));
z=linspace(min([x q]),max([x q]),500);
ppt.curve(ax,z,ppt.finiteReal(f(z)),'P(x)'); ppt.points(ax,x,y,'Nút'); ppt.marker(ax,q,v,'Giá trị tính');
result=sprintf('P(%.8g) ≈ %.12g',q,v);
% Chỉ ẩn nhiễu làm tròn trên màn hình nếu đa thức vẫn khớp các nút và điểm hỏi.
u=c; u(abs(c)<32*eps(max(abs(c))))=0;
if all(abs(polyval(u,[x q])-[y v])<=1e-12*max(abs([y v]),realmin)), c=u; end
note=sprintf('%s    ·    Sai lệch lớn nhất tại nút = %.3g',app.IMethod.Value,max(abs(y-pred)));
if q<min(x) || q>max(x), note=['Ngoại suy ngoài miền dữ liệu.  ' note]; end
info={['P(x) = ' ppt.polyText(c)],note};
data=[x(:) y(:) pred(:) y(:)-pred(:)];
cols={'x','y','P(x)','y - P(x)'};
end
