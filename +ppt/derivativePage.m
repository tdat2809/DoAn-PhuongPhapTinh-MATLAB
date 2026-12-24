function [result,info,data,cols]=derivativePage(app,ax,m)
q=ppt.number(app.AQ.Value); order=app.AOrder.ValueIndex;
if app.ASource.ValueIndex==1
    f=ppt.expression(app.AF.Value); h=ppt.number(app.AH.Value);
    [d,n,v,w,h]=ppt.derivative(m,order,q,h,f,[],[]);
    y0=ppt.finiteReal(f(q));
    z=linspace(q-3*h,q+3*h,300);
    ppt.curve(ax,z,ppt.sample(f,z),'f(x)');
else
    [x,y]=ppt.pairs(app.AX.Value,app.AY.Value);
    [d,n,v,w,h]=ppt.derivative(m,order,q,[],[],x,y);
    app.AH.Value=sprintf('%.8g',h);
    [~,i]=min(abs(x-q)); y0=y(i);
    [xs,idx]=sort(x);
    ppt.curve(ax,xs,y(idx),'Dữ liệu'); ppt.points(ax,x,y,'Nút');
end
lineX=q+[-1.7 1.7]*h;
plot(ax,lineX,y0+d*(lineX-q),'--','Color','#CF5225','LineWidth',2,'DisplayName','Tiếp tuyến gần đúng');
ppt.marker(ax,n,v,'Nút tính');
result=sprintf('f''(%.8g) ≈ %.12g',q,d);
info={sprintf('Sai phân %s    ·    %s    ·    h = %.9g',lower(app.AMethod.Value),app.AOrder.Value,h),...
    'Bảng số liệu ghi từng hệ số đã chia cho h và phần đóng góp vào đạo hàm.'};
cols={'x','y','Hệ số','Hệ số × y'};
data=[n(:) v(:) w(:)/h w(:).*v(:)/h];
end
