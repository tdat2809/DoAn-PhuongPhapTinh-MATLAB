function I=simpson38(x,y)
n=numel(x)-1;
assert(n>=3 && mod(n,3)==0 && numel(y)==n+1,'Simpson 3/8 cần số khoảng N chia hết cho 3.');
h=ppt.gridStep(x);
w=3*ones(size(y));
w(1:3:end)=2;
w([1 end])=1;
I=3*h/8*sum(w.*y);
end
