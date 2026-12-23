function [root,trace]=bisection(f,a,b,tol,n)
% Mỗi dòng lưu k, x_k, f(x_k) và nửa độ rộng khoảng trước khi chia.
assert(a<b && tol>0 && n>=1 && fix(n)==n,'Cần a < b, sai số dương và số lần lặp nguyên dương.');
fa=ppt.finiteReal(f(a)); fb=ppt.finiteReal(f(b));
if fa==0, root=a; trace=[0 a fa 0]; return; end
if fb==0, root=b; trace=[0 b fb 0]; return; end
assert(sign(fa)~=sign(fb),'f(a) và f(b) phải trái dấu. Hãy đổi khoảng hoặc dùng Newton.');
trace=zeros(n,4);
for k=1:n
    root=a/2+b/2;
    fr=ppt.finiteReal(f(root));
    trace(k,:)=[k root fr abs(b/2-a/2)];
    if fr==0 || (trace(k,4)<=tol && abs(fr)<=tol)
        trace=trace(1:k,:); return
    end
    assert(root~=a && root~=b,'Đã chạm giới hạn làm tròn. Kiểm tra tính liên tục hoặc tăng sai số.');
    if sign(fr)==sign(fa), a=root; fa=fr; else, b=root; end
end
error('Chia đôi chưa hội tụ. Kiểm tra tính liên tục, sai số và giới hạn lặp.');
end
