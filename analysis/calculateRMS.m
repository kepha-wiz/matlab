function y=calculateRMS(x,w)
% Moving root mean square.
y=sqrt(movmean(x(:).^2,max(1,round(w)),'Endpoints','shrink'));
end
