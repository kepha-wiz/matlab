function [f,A]=calculateFFT(x,Fs)
% Single-sided amplitude spectrum, with mean removal.
x=x(:)-mean(x); n=numel(x); Y=fft(x); P=abs(Y/n);
m=floor(n/2)+1; A=P(1:m);
if rem(n,2)==0
 if m>2, A(2:end-1)=2*A(2:end-1); end
else
 if m>1, A(2:end)=2*A(2:end); end
end
f=Fs*(0:m-1)'/n;
end
