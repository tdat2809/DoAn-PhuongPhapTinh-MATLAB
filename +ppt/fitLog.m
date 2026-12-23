function [p,eq,ab]=fitLog(x,y)
assert(all(x>0),'Mô hình logarit cần mọi x > 0.');
[a,b]=ppt.fitLine(log(x),y);
p=@(t)a+b*log(t);
eq=sprintf('y = %.9g %+.9g*ln(x)',a,b);
ab=[a b];
end
