function count=testModels
count=0;
x=[2 0 3 1]; y=x.^2+1;
methods={@ppt.interpNewton,@ppt.interpLagrange};
for k=1:2
    [c,p]=methods{k}(x,y);
    check(['coefficients / ' func2str(methods{k})],c,[0 1 0 1]);
    check(['values / ' func2str(methods{k})],p([x 1.5]),[y 3.25]);
    throws(['repeated nodes / ' func2str(methods{k})],@()methods{k}([1 1],[0 1]),'phân biệt');
end
x=1:5;
models={@ppt.fitLinear,@ppt.fitGeometric,@ppt.fitExponential,@ppt.fitPower,@ppt.fitLog};
data={2+3*x,2*3.^x,2*exp(.3*x),2*x.^3,2+3*log(x)};
coeffs=[2 3;2 3;2 .3;2 3;2 3];
query=[9.5 2*3^2.5 2*exp(.75) 2*2.5^3 2+3*log(2.5)];
for k=1:5
    [g,~,ab]=models{k}(x,data{k});
    check(func2str(models{k}),[ab g(2.5)],[coeffs(k,:) query(k)]);
end
throws('regression / identical x',@()ppt.fitLinear([1 1],[2 3]),'khác nhau');
throws('regression / negative y',@()ppt.fitGeometric([1 2],[-1 2]),'y > 0');
throws('regression / log domain',@()ppt.fitLog([0 2],[1 2]),'x > 0');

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
