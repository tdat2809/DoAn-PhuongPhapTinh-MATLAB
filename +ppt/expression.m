function f = expression(s)
% Bộ phân tích biểu thức một biến. Chỉ nhận các phép toán đã liệt kê.
s = lower(strtrim(char(s)));
s = strrep(s,'−','-');
s = regexprep(s,'^([fgy]\(x\)|y)\s*=\s*','');
s = regexprep(s,'^@\(x\)\s*','');
s = regexprep(s,'\s*=\s*0\s*$','');
s = regexprep(s,'\.([*/^])','$1');
assert(~isempty(s) && numel(s)<=250,'Hãy nhập biểu thức theo x, tối đa 250 ký tự.');
[t,gaps] = regexp(s,'(?:\d+\.?\d*|\.\d+)(?:e[+-]?\d+)?|log10|[a-z]+|[()+*/^-]','match','split');
assert(all(cellfun(@(z)isempty(strtrim(z)),gaps)),'Biểu thức chứa ký tự lạ. Dùng dấu * để nhân.');
t{end+1} = '#';
idx=1;
tree=additive();
assert(at('#'),'Kiểm tra dấu ngoặc, tên hàm và dấu nhân *.');
f=@(x)tree(x)+zeros(size(x));

    function yes=at(c)
        yes=strcmp(t{idx},c);
    end
    function node=additive()
        node=product();
        while at('+') || at('-')
            plus=at('+'); idx=idx+1;
            right=product();
            if plus, node=@(x)node(x)+right(x);
            else, node=@(x)node(x)-right(x); end
        end
    end
    function node=product()
        node=unary();
        while at('*') || at('/')
            times=at('*'); idx=idx+1;
            right=unary();
            if times, node=@(x)node(x).*right(x);
            else, node=@(x)node(x)./right(x); end
        end
    end
    function node=unary()
        if at('-') || at('+')
            neg=at('-'); idx=idx+1;
            node=unary();
            if neg, node=@(x)-node(x); end
            return
        end
        node=atom();
        if at('^')
            idx=idx+1;
            pow=unary();
            node=@(x)node(x).^pow(x);
        end
    end
    function node=atom()
        tok=t{idx}; idx=idx+1;
        switch tok
            case 'x'
                node=@(x)x;
            case 'pi'
                node=@(~)pi;
            case 'e'
                node=@(~)exp(1);
            case '('
                node=additive();
                assert(at(')'),'Thiếu dấu ngoặc đóng.');
                idx=idx+1;
            case {'sin','cos','tan','cot','asin','acos','atan','sinh','cosh','tanh',...
                  'exp','log','ln','log10','sqrt','abs','sind','cosd','tand'}
                assert(at('('),'Dùng ngoặc sau tên hàm, ví dụ sin(x).');
                if strcmp(tok,'ln'), tok='log'; end
                op=str2func(tok);
                idx=idx+1;
                arg=additive();
                assert(at(')'),'Thiếu dấu ngoặc đóng của hàm.');
                idx=idx+1;
                node=@(x)op(arg(x));
            otherwise
                val=str2double(tok);
                assert(isfinite(val),'Thiếu toán hạng hoặc tên hàm chưa hỗ trợ. Thử x^2 - 2.');
                node=@(~)val;
        end
    end
end
