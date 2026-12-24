function [result,info,data,cols]=rootsPage(app,ax,m)
f=ppt.expression(app.RF.Value);
a=ppt.number(app.RA.Value); b=ppt.number(app.RB.Value);
tol=ppt.number(app.RTol.Value); n=ppt.number(app.RLimit.Value);
assert(a<b,'Cần a < b để vẽ đồ thị.');
assert(tol>0 && fix(n)==n && n>0 && n<=10000,'Cần sai số dương và giới hạn lặp nguyên từ 1 đến 10000.');
switch m
    case 1
        [r,data]=ppt.bisection(f,a,b,tol,n);
        step='Nửa khoảng';
    case 2
        g=ppt.expression(app.RAux.Value);
        [r,data]=ppt.fixedPoint(f,g,ppt.number(app.RX0.Value),tol,n);
        step='Độ dịch';
    case 3
        df=[];
        if ~isempty(strtrim(app.RAux.Value)), df=ppt.expression(app.RAux.Value); end
        [r,data]=ppt.newtonRoot(f,df,ppt.number(app.RX0.Value),tol,n);
        step='Độ dịch';
end
z=linspace(min(a,r),max(b,r),600);
ppt.curve(ax,z,ppt.sample(f,z),'f(x)');
zero=yline(ax,0,'-','Color','#8196A5');
zero.Annotation.LegendInformation.IconDisplayStyle='off';
ppt.marker(ax,r,f(r),'Nghiệm');
result=sprintf('x ≈ %.12g',r);
info={sprintf('%s    ·    %d lần lặp    ·    |f(x)| = %.6g',app.RMethod.Value,data(end,1),abs(data(end,3))),...
    sprintf('%s cuối = %.6g    ·    Sai số yêu cầu = %.5g',step,data(end,4),tol)};
cols={'Lần lặp','x','f(x)',step};
end
