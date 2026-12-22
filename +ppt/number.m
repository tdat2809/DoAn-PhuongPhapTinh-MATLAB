function v = number(s)
% Đọc hằng số, kể cả pi/2 và 1e-6.
assert(isempty(regexp(lower(char(s)),'x(?!p)','once')),'Ô số không được chứa biến x.');
g=ppt.expression(s);
v=ppt.finiteReal(g(0));
end
