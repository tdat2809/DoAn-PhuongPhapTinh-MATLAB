function [offset,w]=forward(order)
% f'(x) ≈ sum(w .* f(x + offset*h))/h
if order==1
    offset=[0 1]; w=[-1 1];
else
    assert(order==2,'Sai phân tiến hỗ trợ bậc 1 hoặc 2.');
    offset=[0 1 2]; w=[-3 4 -1]/2;
end
end
