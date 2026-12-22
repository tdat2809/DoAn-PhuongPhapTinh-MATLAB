function writeCSV(path,t)
header=reshape(t.ColumnName,1,[]);
writecell([header; num2cell(t.Data)],path,'Encoding','UTF-8');
end
