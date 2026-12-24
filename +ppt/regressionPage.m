function [result,info,data,cols]=regressionPage(app,ax,m)
[x,y]=ppt.pairs(app.DX.Value,app.DY.Value);
q=ppt.number(app.DQ.Value);
if m>=4, assert(q>0,'Mô hình này cần điểm dự đoán > 0.'); end
models={@ppt.fitLinear,@ppt.fitGeometric,@ppt.fitExponential,@ppt.fitPower,@ppt.fitLog};
[f,eq,ab]=models{m}(x,y); ppt.finiteReal(ab);
pred=ppt.finiteReal(f(x)); v=ppt.finiteReal(f(q));
z=linspace(min([x q]),max([x q]),500);
ppt.curve(ax,z,ppt.finiteReal(f(z)),'Hồi quy'); ppt.points(ax,x,y,'Mẫu'); ppt.marker(ax,q,v,'Dự đoán');
result=sprintf('ŷ(%.8g) ≈ %.12g',q,v);
sse=sum((y-pred).^2); sst=sum((y-mean(y)).^2);
if all(y==y(1)), r2='không xác định'; else, r2=sprintf('%.7g',1-sse/sst); end
note=sprintf('R² = %s    ·    RMSE = %.6g    ·    %d điểm',r2,sqrt(sse/numel(x)),numel(x));
if q<min(x) || q>max(x), note=[note '    ·    Ngoại suy']; end
info={eq,note};
data=[x(:) y(:) pred(:) y(:)-pred(:)];
cols={'x','y','Dự đoán','Phần dư'};
end
