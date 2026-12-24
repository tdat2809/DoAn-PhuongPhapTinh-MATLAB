function s=polyText(c)
ppt.finiteReal(c);
s='';
for j=1:numel(c)
    power=numel(c)-j;
    if c(j)==0, continue; end
    if isempty(s)
        if c(j)<0, s='-'; end
    elseif c(j)<0, s=[s ' - ']; %#ok<AGROW>
    else, s=[s ' + ']; %#ok<AGROW>
    end
    if abs(c(j))~=1 || power==0
        s=[s sprintf('%.10g',abs(c(j)))]; %#ok<AGROW>
        if power>0, s=[s '*']; end %#ok<AGROW>
    end
    if power>=1, s=[s 'x']; end %#ok<AGROW>
    if power>1, s=[s sprintf('^%d',power)]; end %#ok<AGROW>
end
if isempty(s), s='0'; end
end
