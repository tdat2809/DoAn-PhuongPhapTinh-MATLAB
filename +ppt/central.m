function [offset,w]=central(order)
assert(order==2,'Sai phân trung tâm dùng công thức bậc 2.');
offset=[-1 1]; w=[-1 1]/2;
end
