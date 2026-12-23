function [p,eq,ab]=fitGeometric(x,y)
assert(all(y>0),'Mô hình hàm mũ cần mọi y > 0.');
[c,m]=ppt.fitLine(x,log(y));
a=exp(c); b=exp(m);
p=@(t)a*b.^t;
eq=sprintf('y = %.9g*(%.9g)^x',a,b);
ab=[a b];
end
