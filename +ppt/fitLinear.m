function [p,eq,ab]=fitLinear(x,y)
[a,b]=ppt.fitLine(x,y);
p=@(t)a+b*t;
eq=sprintf('y = %.9g %+.9g*x',a,b);
ab=[a b];
end
