function y=sample(f,x)
y=f(x); y(~isfinite(y) | imag(y)~=0)=NaN; y=real(y);
end
