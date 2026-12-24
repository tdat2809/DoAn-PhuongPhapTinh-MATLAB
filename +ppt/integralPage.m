function [result,info,data,cols]=integralPage(app,ax,m)
if app.TSource.ValueIndex==1
    f=ppt.expression(app.TF.Value);
    a=ppt.number(app.TA.Value); b=ppt.number(app.TB.Value); n=ppt.number(app.TN.Value);
    [I,x,y]=ppt.integrate(m,a,b,n,f,[],[]);
else
    [xs,ys]=ppt.pairs(app.TX.Value,app.TY.Value);
    a=min(xs); b=max(xs);
    if ~isempty(strtrim(app.TA.Value)), a=ppt.number(app.TA.Value); end
    if ~isempty(strtrim(app.TB.Value)), b=ppt.number(app.TB.Value); end
    [I,x,y]=ppt.integrate(m,a,b,[],[],xs,ys);
end
if a==b, x=x(1); y=y(1); end
n=numel(x)-1;
if app.TSource.ValueIndex==2, app.TN.Value=num2str(n); end
if n>0
    [u,v,label]=quadratureCurve(x,y,m);
    area(ax,u,v,'FaceColor','#8DDACF','FaceAlpha',.55,'EdgeColor','none','DisplayName','Miền tích phân');
    ppt.curve(ax,u,v,label);
end
if n<=100, ppt.points(ax,x,y,'Nút'); end
result=sprintf('I ≈ %.12g',I);
info={sprintf('%s    ·    Từ %.8g đến %.8g    ·    N = %d',app.TMethod.Value,a,b,n),...
    'Bảng liệt kê các nút theo x tăng dần. Đảo cận sẽ đổi dấu kết quả.'};
data=[(0:n)' x(:) y(:)]; cols={'i','x','y'};
end

function [u,v,label]=quadratureCurve(x,y,m)
% Vẽ đa thức cục bộ trên mỗi nhóm 2 hoặc 3 khoảng của Simpson.
u=x; v=y; label='Đường nối nút';
if m==1 || numel(x)>601, return; end
label=sprintf('Đa thức từng đoạn bậc ≤ %d',m);
t=linspace(0,m,41);
u=[]; v=[];
for j=1:m:numel(x)-1
    c=polyfit(0:m,y(j:j+m),m);
    u=[u linspace(x(j),x(j+m),41)]; %#ok<AGROW>
    v=[v polyval(c,t)]; %#ok<AGROW>
end
end
