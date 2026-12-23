function I=simpson13(x,y)
n=numel(x)-1;
assert(n>=2 && mod(n,2)==0 && numel(y)==n+1,'Simpson 1/3 cần số khoảng N chẵn và ít nhất 2.');
h=ppt.gridStep(x);
I=h/3*(y(1)+y(end)+4*sum(y(2:2:n))+2*sum(y(3:2:n-1)));
end
