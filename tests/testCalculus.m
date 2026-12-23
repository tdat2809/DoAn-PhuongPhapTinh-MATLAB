function count=testCalculus
count=0;
f=ppt.expression('f(x) = x.^3 - x - 2');
r=1.521379706804568;
[a,T]=ppt.bisection(f,1,2,1e-6,100);
check('bisection',[a T(end,1)],[r 22],1e-6);
check('bisection / endpoint',ppt.bisection(@sin,0,1,1e-8,50),0);
[a,T]=ppt.fixedPoint(f,ppt.expression('(x+2)^(1/3)'),1.5,1e-6,100);
check('fixed point',[a T(end,1)],[r 7],1e-6);
[a,T]=ppt.newtonRoot(f,@(x)3*x^2-1,1.5,1e-6,100);
check('Newton / analytic',[a T(end,1)],[r 3],1e-6);
check('Newton / numerical',ppt.newtonRoot(f,[],1.5,1e-10,50),r);
throws('bisection / same sign',@()ppt.bisection(@(x)x^2+1,-1,1,1e-8,50),'trái dấu');
throws('bisection / pole',@()ppt.bisection(@(x)1/x,-1,1,1e-8,50),'hữu hạn');
throws('fixed point / false solution',@()ppt.fixedPoint(f,@(x)x,1,1e-8,5),'chưa hội tụ');
throws('Newton / zero derivative',@()ppt.newtonRoot(@(x)x^2-1,@(x)2*x,0,1e-6,50),'bằng 0');

x=0:4; y=x.^2;
cases=[1 1 5;1 2 4;2 1 3;2 2 4;3 2 4];
for j=1:5
    m=cases(j,1); o=cases(j,2);
    check(sprintf('D%d order %d / table',m,o),ppt.derivative(m,o,2,[],[],x,y),cases(j,3));
    check(sprintf('D%d order %d / function',m,o),ppt.derivative(m,o,2,1,@(z)z.^2,[],[]),cases(j,3));
end
check('central / sin',ppt.derivative(3,2,1,.01,@sin,[],[]),cos(1),1e-5);
throws('derivative / left edge',@()ppt.derivative(3,2,0,[],[],x,y),'Thiếu nút');
throws('derivative / h = 0',@()ppt.derivative(1,1,0,0,@sin,[],[]),'dương');
throws('derivative / no node',@()ppt.derivative(1,1,.5,[],[],x,y),'một nút');
throws('derivative / uneven',@()ppt.derivative(1,1,1,[],[],[0 1 3],[1 2 3]),'cách đều');

x=0:6; y=x.^3; refF=[37/144 .25 .25]; refT=[333 324 324];
for m=1:3
    check(sprintf('I%d / function',m),ppt.integrate(m,0,1,6,@(v)v.^3,[],[]),refF(m));
    check(sprintf('I%d / table',m),ppt.integrate(m,[],[],[],[],x,y),refT(m));
end
check('Simpson 1/3 / selected range',ppt.integrate(2,1,3,[],[],x,y),20);
check('Simpson 3/8 / reverse bounds',ppt.integrate(3,1,0,6,@(z)z.^3,[],[]),-.25);
check('zero range',ppt.integrate(2,1,1,6,@sin,[],[]),0);
check('trapezoid / uneven',ppt.trapezoid([0 1 3],[0 1 9]),10.5);
check('Simpson 1/3 / constant',ppt.integrate(2,0,3,6,ppt.expression('5'),[],[]),15);
throws('Simpson 1/3 / odd',@()ppt.simpson13(0:3,0:3),'chẵn');
throws('Simpson 3/8 / invalid N',@()ppt.simpson38(0:4,0:4),'chia hết');
throws('Simpson / uneven',@()ppt.simpson13([0 1 3],[1 2 3]),'cách đều');
throws('integral / outside table',@()ppt.integrate(1,-1,1,[],[],x,y),'trùng');
throws('integral / invalid domain',@()ppt.integrate(1,-1,1,4,@sqrt,[],[]),'không thực');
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
