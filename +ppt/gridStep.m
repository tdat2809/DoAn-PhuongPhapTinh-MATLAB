function h=gridStep(x)
delta=diff(x);
assert(~isempty(delta) && all(delta>0),'Cần các nút x tăng nghiêm ngặt, không lặp.');
h=(x(end)-x(1))/(numel(x)-1);
assert(all(abs(delta-h)<=min(1e-5*h,1e-9*h+32*eps(max(abs(x))))),...
    'Phương pháp này cần các nút x cách đều.');
end
