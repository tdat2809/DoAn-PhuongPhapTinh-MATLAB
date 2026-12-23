function [p,eq,ab]=fitExponential(x,y)
assert(all(y>0),'Mô hình mũ cơ số e cần mọi y > 0.');
[c,b]=ppt.fitLine(x,log(y));
a=exp(c);
p=@(t)a*exp(b*t);
eq=sprintf('y = %.9g*exp(%.9g*x)',a,b);
ab=[a b];
end
