function [offset,w]=backward(order)
if order==1
    offset=[-1 0]; w=[-1 1];
else
    assert(order==2,'Sai phân lùi hỗ trợ bậc 1 hoặc 2.');
    offset=[-2 -1 0]; w=[1 -4 3]/2;
end
end
