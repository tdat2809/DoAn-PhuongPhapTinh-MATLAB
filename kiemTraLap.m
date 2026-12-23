function kiemTraLap(tol,n)
if ~isscalar(tol) || ~isfinite(tol) || tol<=0
    error('PPT:SaiSo','Sai số phải dương.');
end
if ~isscalar(n) || ~isfinite(n) || n~=fix(n) || n<1 || n>2000
    error('PPT:LanLap','Số lần lặp tối đa phải là số nguyên từ 1 đến 2000.');
end
end
