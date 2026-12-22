function run_tests(includeUI)
% Chạy các bộ kiểm thử đã có. Dùng run_tests(false) để bỏ qua giao diện.
if nargin<1, includeUI=true; end
root=fileparts(mfilename('fullpath'));
prev=pwd; oldpath=path;
cleanup=onCleanup(@()restoreEnvironment(prev,oldpath));
cd(root); addpath(fullfile(root,'tests')); rehash;
fprintf('MATLAB %s\n',version);
models=present(root,{'interpolationPage','regressionPage'},'testModels');
calculus=present(root,{'rootsPage','derivativePage','integralPage'},'testCalculus');
a=testInput; b=0;
if models
    a=a+testModels;
else
    fprintf('PENDING  Nội suy và hồi quy\n');
end
if calculus
    a=a+testCalculus;
else
    fprintf('PENDING  Tìm nghiệm, đạo hàm và tích phân\n');
end
if includeUI, b=testInterface(models,calculus); end
if models && calculus && includeUI
    assert(a==64 && b==35);
end
fprintf('PASS: %d cases (%d numerical, %d interface)\n',a+b,a,b);
end

function has=present(root,entries,test)
files=[fullfile(root,'tests',[test '.m']),fullfile(root,'+ppt',strcat(entries,'.m'))];
flags=isfile(files);
assert(all(flags) || ~any(flags),'Thiếu tệp trong gói %s. Cần chép đủ cả +ppt và tests.',test);
has=all(flags);
end

function restoreEnvironment(prev,oldpath)
cd(prev); path(oldpath);
end
