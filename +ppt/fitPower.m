function [p,eq,ab]=fitPower(x,y)
assert(all(x>0) && all(y>0),'Mô hình lũy thừa cần x > 0 và y > 0.');
[c,b]=ppt.fitLine(log(x),log(y));
a=exp(c);
p=@(t)a*t.^b;
eq=sprintf('y = %.9g*x^(%.9g)',a,b);
ab=[a b];
end
