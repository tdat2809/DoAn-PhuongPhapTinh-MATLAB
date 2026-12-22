function [x,y]=pairs(xs,ys)
x=readList(xs); y=readList(ys);
assert(numel(x)==numel(y) && numel(x)>=2,'Cần ít nhất hai cặp x, y với số phần tử bằng nhau.');
end

function v=readList(s)
s=strtrim(char(s));
if startsWith(s,'[') && endsWith(s,']'), s=s(2:end-1); end
parts=regexp(strtrim(s),'[\s,;]+','split');
v=str2double(parts);
assert(isreal(v) && all(isfinite(v)),'Nhập dãy số thực, cách bằng khoảng trắng. Dùng dấu chấm thập phân.');
v=reshape(v,1,[]);
end
