function y = finiteReal(y)
assert(isreal(y) && all(isfinite(y(:))), ...
    'Kết quả không hữu hạn hoặc không thực. Kiểm tra miền xác định và dữ liệu.');
end
