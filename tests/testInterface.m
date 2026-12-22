function count=testInterface(hasModels,hasCalculus)
% Kích hoạt callback thật của .mlapp, so sánh cả kết quả hiển thị và bảng.
count=0; app=PhuongPhapTinh;
cleanup=onCleanup(@()delete(app));
assert(numel(app.Tabs.Children)==6);
app.Tabs.SelectedTab=app.GTab;
assert(strcmp(app.Member1Name.Text,'Phạm Sĩ Bình') && strcmp(app.Member2Name.Text,'Hồ Trí Anh') ...
    && strcmp(app.Member3Name.Text,'Trần Tấn Đạt'));
ok('six tabs and team');
if hasCalculus
    for k=1:3
        choose(app.RMethod,k); press(app.RExample);
        result('R',1.5213797068,1e-6);
        assert(abs(app.RView.UserData.Data(end,3))<=1e-6);
    end
    app.RAux.Value=''; press(app.RRun); result('R',1.5213797068,1e-6);
    press(app.RView); assert(strcmp(app.RView.UserData.Visible,'on'));
    press(app.RView); assert(strcmp(app.RAxes.Visible,'on')); ok('view switch');
    for src=1:2
        choose(app.ASource,src); press(app.AExample);
        for k=1:3
            choose(app.AMethod,k);
            for order=1:2
                if k==3 && order==1, continue; end
                choose(app.AOrder,order);
                refs=[.53608598101 .54032010495;.54450062074 .54032052568;0 .54029330087];
                if src==2, refs=[5 4;3 4;0 4]; end
                press(app.ARun); result('A',refs(k,order));
                if src==2, assert(strcmp(app.AH.Value,'1')); end
            end
        end
        choose(app.TSource,src); press(app.TExample);
        refs=[37/144 .25 .25;333 324 324];
        for k=1:3
            choose(app.TMethod,k); press(app.TRun); result('T',refs(src,k));
        end
    end
    app.TA.Value='3'; app.TB.Value='0'; press(app.TRun);
    result('T',-20.25); assert(strcmp(app.TN.Value,'3'));
    path=[tempname '.csv']; fileCleanup=onCleanup(@()deleteIfPresent(path));
    ppt.writeCSV(path,app.TView.UserData);
    c=readcell(path,'Encoding','UTF-8');
    assert(isequal(size(c),[5 3]) && c{5,3}==27);
    ok('CSV round trip');
    choose(app.TSource,1); app.TN.Value='5'; press(app.TRun);
    assert(contains(app.TInfo.Value{1},'chia hết')); ok('UI rejects N=5');
else
    for page='RAT'
        press(app.([page 'Example']));
        assert(strcmp(app.([page 'Result']).Text,'Chưa có hàm tính'));
        assert(strcmp(app.([page 'Export']).Enable,'off'));
        ok(['waiting for module ' page]);
    end
end
if hasModels
    for k=1:2
        choose(app.IMethod,k); press(app.IRun); result('I',3.25);
        assert(contains(app.IInfo.Value{1},'x^2 + 1'));
    end
    values=[7.115 6.4456572244 6.4456572244 7.1026340461 7.5455766767];
    for k=1:5
        choose(app.DMethod,k); press(app.DRun); result('D',values(k));
    end
    app.IX.Value='1 1'; app.IY.Value='2 3'; press(app.IRun);
    assert(strcmp(app.IExport.Enable,'off') && isempty(app.IView.UserData.Data) && ...
        contains(app.IInfo.Value{1},'phân biệt')); ok('UI rejects duplicate nodes');
    press(app.IExample); result('I',3.25);
else
    for page='ID'
        press(app.([page 'Example']));
        assert(strcmp(app.([page 'Result']).Text,'Chưa có hàm tính'));
        assert(strcmp(app.([page 'Export']).Enable,'off'));
        ok(['waiting for module ' page]);
    end
end
app.RF.Value='x^2-4'; app.RF.ValueChangedFcn(app.RF,[]);
assert(isempty(app.RView.UserData.Data) && strcmp(app.RExport.Enable,'off')); ok('stale data cleared');

    function result(p,expected,tol)
        if nargin<3, tol=1e-8; end
        app.Tabs.SelectedTab=app.([p 'Tab']);
        text=app.([p 'Result']).Text;
        assert(contains(text,'≈'),'%s: %s',p,app.([p 'Info']).Value{1});
        v=str2double(extractAfter(text,'≈'));
        assert(abs(v-expected)<tol,'Result %g vs %g',v,expected);
        assert(~isempty(app.([p 'View']).UserData.Data) && ~isempty(app.([p 'Axes']).Children));
        ok(sprintf('%s%d  %.12g',p,app.([p 'Method']).ValueIndex,v));
    end
    function ok(name)
        fprintf('OK  UI / %s\n',name);
        count=count+1;
    end
end
function choose(h,k)
h.ValueIndex=k;
h.ValueChangedFcn(h,[]);
end
function press(h)
h.ButtonPushedFcn(h,[]);
end
function deleteIfPresent(path)
if isfile(path), delete(path); end
end
