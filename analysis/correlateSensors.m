function r=correlateSensors(x,y)
% Pearson correlation; association does not establish causation.
x=x(:); y=y(:); n=min(numel(x),numel(y)); x=x(1:n); y=y(1:n);
if n<2 || std(x)==0 || std(y)==0, r=NaN; else, C=corrcoef(x,y); r=C(1,2); end
end
