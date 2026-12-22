function count=testInput
count=0;
f=ppt.expression('f(x) = x.^3 - x - 2');
check('expression / polynomial',f([1 2 3]),[-2 4 22]);
g=ppt.expression('@(x) -x^2+2^-1+sqrt(4)+sin(pi/2)+ln(e)+log10(100)');
check('expression / precedence and log10',g(2),2.5);
check('expression / constant',ppt.number('pi/2'),pi/2);
check('expression / right power',ppt.number('2^3^2'),512);
throws('parser / unknown function',@()ppt.expression('magic(3)'),'chưa hỗ trợ');
throws('parser / commands',@()ppt.expression('x;clear'),'ký tự lạ');
throws('parser / parenthesis',@()ppt.expression('sqrt(x'),'ngoặc');
throws('parser / invalid scalar',@()ppt.number('x'),'biến x');
[x,y]=ppt.pairs('[1 2,3]','1;4;9');
check('data / separators',[x y],[1 2 3 1 4 9]);
throws('data / lengths',@()ppt.pairs('1 2','5'),'số phần tử');
    function check(name,actual,expected,tol)
        if nargin<4, tol=1e-10; end
        assert(isequal(size(actual),size(expected)) && all(abs(actual-expected)<=tol,'all'),...
            '%s failed: %s vs %s',name,mat2str(actual),mat2str(expected));
        fprintf('OK  %s   %s\n',name,mat2str(actual,12));
        count=count+1;
    end
    function throws(name,fn,expected)
        try
            fn();
        catch e
            assert(contains(e.message,expected),'%s: %s',name,e.message);
            fprintf('OK  %s (rejected)\n',name);
            count=count+1;
            return
        end
        error('Expected rejection: %s',name);
    end
end
